From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx config validation fails when using hostname in proxypass or upstreams
Date: Mon, 21 Oct 2024 10:07:09 +0000
Message-ID: <207409.c2426222160@nixpkgs.nixlore.dev>
In-Reply-To: <207409@nixpkgs.nixlore.dev>
References: <207409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207409#issuecomment-2426222160
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm deploying my config via `deploy-rs`. I also have configured a `proxy_pass` with a hostname. On some deployments it fails with the same reason: `host not found in upstream "example.com" in /etc/nginx/nginx.conf:190` (I have `services.nginx.enableReload` configured, this is why it's pointing to `/etc/nginx/nginx.conf`).

The reason is that nginx checks the hostname during the startup phase. Sometimes on deployment some services which are required to resolve the hostname are stopped while nginx config is checked.
I found the reason and a workaround described in this article: https://sandro-keil.de/blog/let-nginx-start-if-upstream-host-is-unavailable-or-down/

But the root cause is still related to the way how nix restarts the services.

It's only happening when some other services than nginx are restarted. Here's the (shortened) list of services which are stopped which cause a deployment failure:
```stopping the following units: acme-fixperms.service, acme-lockfiles.service, audit.service, kmod-static-nodes.service, [...] network-local-commands.service, nscd.service, [...] systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.service, systemd-networkd.socket, systemd-oomd.service, systemd-oomd.socket, systemd-resolved.service, systemd-sysctl.service, systemd-timedated.service, systemd-timesyncd.service, systemd-tmpfiles-resetup.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, systemd-vconsole-setup.service```

Probably it's related to one of those: `systemd-networkd-wait-online.service, systemd-networkd.service, systemd-networkd.socket, systemd-resolved.service`.

So the solution would be a multi-phase restart. First, services related to networking should be fully restarted, then the services depending on them (nginx in my case).

Maybe we can add another service dependency in the systemd service. As there already is a dependency on `network.target` (https://github.com/NixOS/nixpkgs/blob/ed0aa37a40e19db930ca2b7841106fdc81138b0e/nixos/modules/services/web-servers/nginx/default.nix#L1247) maybe we also need to also add `network-online.target` or something related to `systemd-resolved` by default. Or maybe the dependency must be set with `requires` instead of `after` but I'm not experienced enough with systemd configuration to make an educated suggestion.

Of course this should be configurable because maybe there is a use case where nginx should run without a network/dns-resolver available.
But I think the new dependency should be configured by default as I now had more than one outage caused by this.

From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Mon, 25 Mar 2024 18:03:07 +0000
Message-ID: <247118.c2018595539@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#issuecomment-2018595539
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the module and reworked it a bit as well as updated everything to the newest versions:
- https://git.lel.lol/patrick/nix-config/src/branch/master/modules/netbird-server.nix
- https://git.lel.lol/patrick/nix-config/src/branch/master/modules/netbird-dashboard.nix

There are still a few thing missing in this draft most notably:
- systemd hardening
- secret management
- better documentation
But I wanted to post the draft here as a suggestion for further work.
## Notable things I've changed
### Split modules
as far as I see there is no reason that the dashboard and the server need to be on the same host.
I don't even think the different parts of the server, the management API and the signal server need to be on the same host
so to be completely flexible we might even want to to change those.
### dashboard templating
I've changed the dashboard templating to use a derivation so it's only done once at build time and not on every restart.
### Used RFC 42 style settings
Instead of this weird back and forth from Environment to templated json I've directly used json. I think this enables user to better configure the server to their need but it also forces us to always keep the defaults updated and might make configuring harder as the json values are pretty undocumented.
### OIDC autoconfig
 Turns out netbird is able to automatically get the oidc config from the AutoConfigEndpoint. It does so automatically and overwrites any values set in the config so we can just skip those.

## Things I'm still unsure about
### secret management
Some of those secrets are not a secret at all. Namely, the dashboard client secret is templated into the statically served frontend and thus open for anyone who can reach the webpage. For this reason I would oppose exposing this secret as a `file` option to not give user a false sense of security but make them very aware that if their Identity provider depends on this being secret that they should be careful.
Gladly, this secret is not needed most of the time, as OIDC supports `public clients` which should not need a secret.
As for the other client secret I'm not sure. I think netbird support using different IDP clients for different things, but my IDP does not support such a setup so I can't test if there is a need or use for the other secrets to be actually secret, in which case we should support them being read from files.

### IDP management
netbird has an IDP manager which can be used to read additional information from the IDP in a way that standart oidc does not support. But this only work if you use one of their supported IDPs, which I do not so again I'm unable to check if my config works for this case of if we need additional things.

### device Authorization
Same thing my IDP does no provide any device authorization so I can't test my config.

### Nginx setup
So far I've only exposed the nginx config for serving the frontend. You also may need additional config if you use nginx as a reverse proxy to correctly route all the other parts, management and signal. But as I don't want to assume people use nginx as a reverse proxy I think it would be better to just document what endpoints need to be reachable and let people set it up themselves.

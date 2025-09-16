From: "mgord9518" <mgord9518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Tue, 16 Sep 2025 05:23:35 +0000
Message-ID: <162686.c3295385984@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-3295385984
X-GitHub-Login: mgord9518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue breaks my containers' networking on occasion, as (what I think is happening) my host briefly has a nonfunctional `/etc/resolv.conf`, which is copied to the container. Seconds later, my host fixes it, but the container still has a broken resolv.conf and cannot connect to the internet. I have to reboot the container to fix it, which is very annoying especially for services that need to always be connected. The following workaround seems to be the best for my use-case where I use a VPN which modifies `resolv.conf`

```nix
containers.syncthing = {
  autoStart = true;

  bindMounts = { "/etc/resolv.conf" = { hostPath = "/etc/resolv.conf"; isReadOnly = true; }; };

  config = { config, pkgs, lib, ... }: {
    ...
    networking.useHostResolvConf = false;
    ...
  }
}
```

I may be missing something here, but why does the default option copy the host file instead of bind-mounting it? Shouldn't binding be the behavior if you actually want it to reflect the host?

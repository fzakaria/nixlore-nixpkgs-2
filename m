From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.caddy.serviceConfig.StateDirectory = "foobar"; - breaks nixos-rebuild
Date: Sat, 18 Jun 2022 08:08:31 +0000
Message-ID: <177870.c1159393194@nixpkgs.nixlore.dev>
In-Reply-To: <177870@nixpkgs.nixlore.dev>
References: <177870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177870#issuecomment-1159393194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/158602 improves the error message a bit:

```
nix-repl> (nixos { services.caddy.enable = true; systemd.services.caddy.serviceConfig = {  StateDirectory = "caddy";  Environment = "HOME=%S/caddy";}; fileSystems."/".device = "x"; boot.loader.grub.enable = false; }).config.system.build.toplevel

error: The definitions for systemd unit options should be either all lists, representing repeatable options, or all non-lists, but for the option systemd.services.caddy.serviceConfig.StateDirectory, the definitions are a mix of list and non-list
       - In `nixpkgs/nixos/modules/services/web-servers/caddy/default.nix':
           [
             "caddy"
           ]
       - In `nixpkgs/pkgs/top-level/all-packages.nix': "caddy"
```

To make this not an error, we should add proper NixOS options for all systemd settings, formalizing the knowledge that `StateDirectory` always behaves like a set.

cc @NixOS/systemd

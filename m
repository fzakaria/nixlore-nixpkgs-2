From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Thu, 20 Jul 2023 18:25:05 +0000
Message-ID: <180175.c1644392870@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1644392870
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I put this line in my configuration.nix (systemd.services.NetworkManager-wait-online.enable = lib.mkForce false;), but then I get this error:

Looks like `nixos-generate-config` adds this in the beginning of /etc/nixos/configuration.nix:

```
[...snip comment block...]

{ config, pkgs, ... }:
```

whereas most people eventually modify that to `{ config, pkgs, lib, ... }:`, providing configuration.nix with the missing `lib` argument.

I think nixos-generate-config should be updated to include `lib` by default. Although the default config doesn't need/use `lib`, it quickly becomes something new NixOS users want to use.

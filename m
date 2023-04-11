From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 19:32:40 +0000
Message-ID: <169116.rc1163241251@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163241251
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
> @@ -8,25 +8,48 @@ let
> [...]
> -        ip link
> -        ip link show eth0 ${if predictable then "&&" else "||"} exit 1
> -      '';
> +      boot.initrd.postDeviceCommands = script;
> +
> +      boot.initrd.systemd = {
> +        enable = systemdStage1;
> +        initrdBin = [ pkgs.iproute ];

Had to change occurences of `iproute` with `iproute2` to be able to run the tests:
```diff
- pkgs.iproute
+ pkgs.iproute2
```

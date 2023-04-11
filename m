From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 20:24:26 +0000
Message-ID: <169116.rc1163287923@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163241251@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163241251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163287923
X-GitHub-Login: ElvishJerricco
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

@0x4A6F I've tried it both ways and I get the exact same derivation, and it builds successfully. There must be something one of us is missing?

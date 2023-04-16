From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OVMF: support RiscV64
Date: Sun, 16 Apr 2023 14:48:35 +0000
Message-ID: <226485.rc1167958228@nixpkgs.nixlore.dev>
In-Reply-To: <226485.patch.6bf50a943f88@nixpkgs.nixlore.dev>
References: <226485@nixpkgs.nixlore.dev> <226485.patch.6bf50a943f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226485#discussion_r1167958228
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -52,30 +57,34 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
> [...]
> +
> +  postFixup =
> +  let
> +    shortName = builtins.elemAt (lib.splitString "/" suffix) 1;
> +  in ''
>      mkdir -vp $fd/FV
> -    mkdir -vp $fd/AAVMF
> +    mkdir -vp $fd/${suffix}

I'm not really satisfied about this mess, I will probably suggest a cleanup to upstream.

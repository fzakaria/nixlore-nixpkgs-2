From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ventoy: 1.0.90 -> 1.0.91
Date: Wed, 12 Apr 2023 08:44:16 +0000
Message-ID: <225826.rc1163817580@nixpkgs.nixlore.dev>
In-Reply-To: <225826.patch.9aecd5e65ef2@nixpkgs.nixlore.dev>
References: <225826@nixpkgs.nixlore.dev> <225826.patch.9aecd5e65ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225826#discussion_r1163817580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy/default.nix b/pkgs/tools/cd-dvd/ventoy/default.nix
> @@ -200,10 +201,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ AndersonTorres ];
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
>      platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "mipsel-linux" ];
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    mainProgram = "ventoy";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];

Removing with here does not really improve readability

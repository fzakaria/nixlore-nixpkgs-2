From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: 784-october-preview -> 822-december-preview
Date: Fri, 07 May 2021 04:21:11 +0000
Message-ID: <121806.rc627913851@nixpkgs.nixlore.dev>
In-Reply-To: <121806.patch.c01b11ee88fb@nixpkgs.nixlore.dev>
References: <121806@nixpkgs.nixlore.dev> <121806.patch.c01b11ee88fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121806#discussion_r627913851
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -35,25 +35,29 @@ let
> [...]
>    inherit version src;
>  
> -  hardeningDisable = [ "format" ];
> -  cmakeFlags = [ "-DCMAKE_INCLUDE_PATH=${cryptopp}/include/cryptopp" ];
> -
> +  # Fixes hardening
>    patches = [
>      (fetchpatch {

do you mind adding a comment about what the intent of the patch is doing, and when the patch is likely not to be needed
```
    # does x, y, z. Should be able to be removed after >=X.Y.Z
    (fetchpatch {
```

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: use date from nix store
Date: Fri, 05 Mar 2021 23:15:24 +0000
Message-ID: <115212.rc588777860@nixpkgs.nixlore.dev>
In-Reply-To: <115212.patch.9e2dcd36904d@nixpkgs.nixlore.dev>
References: <115212@nixpkgs.nixlore.dev> <115212.patch.9e2dcd36904d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115212#discussion_r588777860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfaketime/default.nix b/pkgs/development/libraries/libfaketime/default.nix
> @@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./no-date-in-gzip-man-page.patch
> +    ./nix-store-date.patch

Or use `substituteAll` function here to replace the placeholder directly in the patch.

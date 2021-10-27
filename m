From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: patch to fix double free / avoid core dump
Date: Wed, 27 Oct 2021 12:27:18 +0000
Message-ID: <143138.rc737412540@nixpkgs.nixlore.dev>
In-Reply-To: <143138.rc737411400@nixpkgs.nixlore.dev>
References: <143138@nixpkgs.nixlore.dev> <143138.rc737411400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143138#discussion_r737412540
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-BWbvGetXXCXbfPRY+u6gEfzBmX8PLSnI6a5vfCByiC0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # fixes double free (https://github.com/dunst-project/dunst/issues/957)
> +      url = "https://github.com/dunst-project/dunst/commit/dc8efbbaff0e9ba881fa187a01bfe5c033fbdcf9.patch";
> +      sha256 = "0mk1ryr3ij8nhip6nc43hgp8ydgjz27s592z7hi4dk561z6x40jc";

With this diff, it functions correctly. Nix won't already `fetchpatch` if it has the `sha256` in-store so it never validates the URL locally if you happen to have the other hash already in the store.

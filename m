From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Tue, 01 Sep 2020 19:47:16 +0000
Message-ID: <94637.rc481390565@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc480777976@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc480777976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r481390565
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,18 +67,18 @@ in stdenv.mkDerivation {
> [...]
> -        "${lib.getLib stdenv.cc.cc}/lib"
> -        "${lib.getLib stdenv.glibc}/lib"
> -      ];
> +      libPath = (lib.concatStringsSep " "
> +        (builtins.map (x: ''\"-L${x}\"'') [
> +          "${lib.getLib libgccjit}/lib"
> +          "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
> +          "${lib.getLib stdenv.cc.cc}/lib"

OK - happy to remove that; the fewer unnecessary entries, the better. Speaking of, I didn't see the `"${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"` have any meaningful effect, either - do you know why that one is necessary?

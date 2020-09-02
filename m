From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Wed, 02 Sep 2020 02:52:49 +0000
Message-ID: <94637.rc481581259@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc480777976@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc480777976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r481581259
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

Yup - that's the ones I have now, plus the bin dirs from the platform cc & bintools. I just got that working with an unwrapped emacs binary, so I think that change I just pushed should be it.

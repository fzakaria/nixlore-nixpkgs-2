From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Tue, 01 Sep 2020 04:26:42 +0000
Message-ID: <94637.rc480777976@nixpkgs.nixlore.dev>
In-Reply-To: <94637.patch.04fffd6cae88@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.patch.04fffd6cae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r480777976
X-GitHub-Login: mjlbach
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

I'm not sure `"${lib.getLib stdenv.cc.cc}/lib"` is necessary, I don't know why I had this in LIBRARY_PATH originally. Tested without and seems fine, but also harmless to leave in.

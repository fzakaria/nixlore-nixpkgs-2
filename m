From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sun, 30 Aug 2020 03:56:52 +0000
Message-ID: <94637.rc479717955@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc479659523@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc479659523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479717955
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,18 +67,18 @@ in stdenv.mkDerivation {
> [...]
>      (lib.optionalString nativeComp (let
> -      libPath = lib.concatStringsSep ":" [
> -        "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
> -        "${lib.getLib stdenv.cc.cc}/lib"
> -        "${lib.getLib stdenv.glibc}/lib"
> -      ];
> +      libPath = (lib.concatStringsSep " "
> +        (builtins.map (x: ''\"-L${x}\"'') [

Yes, the guix packaging for native-comp explicitly uses the -B option https://github.com/flatwhatson/guix-channel/commit/f9bf0a476cb37a3718dfb9d6a78f22c33504ae97 else it complains about not finding crti.o, crtbeginS.o, and -lgcc. I haven't been able to compile this successfully else I'd test.

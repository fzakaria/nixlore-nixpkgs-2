From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Tue, 27 Jan 2026 18:48:28 +0000
Message-ID: <235203.rc2733374523@nixpkgs.nixlore.dev>
In-Reply-To: <235203.patch.64dfec21b34d@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev> <235203.patch.64dfec21b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#discussion_r2733374523
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation {
>    # A native compiler is needed to build tools needed at build time
>    depsBuildBuild = [ buildPackages.stdenv.cc perl ];
>  
> -  buildInputs = [ xz.bin bash libintl ]
> +  buildInputs = [ xz.bin bash libintl perlPackages.ArchiveZip ]

Does it work? The derivation isn't built with `buildPerlPackage`, I'm not sure `perl` will find this dependency.
The NixOS wiki suggests a way of making these dependencies available: https://wiki.nixos.org/wiki/Perl#Wrappers_for_installed_programs.

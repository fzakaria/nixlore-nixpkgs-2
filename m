From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 15:30:06 +0000
Message-ID: <105155.rc532051911@nixpkgs.nixlore.dev>
In-Reply-To: <105155.patch.6cf25f9dbdef@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.patch.6cf25f9dbdef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532051911
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -38,6 +38,7 @@ assert x11Support -> tcl != null
>  with stdenv.lib;
>  
>  let
> +  buildPackages = pkgsBuildHost;

Actually I wonder if we can get rid of this:

For example, `buildPackages.stdenv.cc` => `pkgsBuildBuild.targetPackages.stdenv.cc` which is kind of a mouthful, but I like it because it this is the `cc` for `BuildBuild` (holds for all `pkgsXxYy.targetPackages.stdenv.cc`, that is the `cc` for `XxYy`)

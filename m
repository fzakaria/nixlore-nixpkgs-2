From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 30 Aug 2023 22:20:37 +0000
Message-ID: <240498.rc1310892341@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1310892341
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -10,60 +12,92 @@ in
>  
>    libcufile = prev.libcufile.overrideAttrs (oldAttrs: {
>      buildInputs = oldAttrs.buildInputs ++ [
> -      prev.libcublas
> +      prev.libcublas.lib

We probably want `final` unless it triggers an infinite recursion

EDIT: in a bunch of overrides down below too. Otherwise we might end up having multiple versions of `libcublas` (&c) in the closure

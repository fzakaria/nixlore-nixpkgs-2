From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: fix /usr/bin/file impurity affecting cross-compilation
Date: Thu, 31 Mar 2022 23:15:01 +0000
Message-ID: <166722.rc840097848@nixpkgs.nixlore.dev>
In-Reply-To: <166722.patch.5117d4a88b38@nixpkgs.nixlore.dev>
References: <166722@nixpkgs.nixlore.dev> <166722.patch.5117d4a88b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166722#discussion_r840097848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -36,6 +37,25 @@ stdenv.mkDerivation rec {
> [...]
> +  # x86_64-kfreebsd, *-solaris, *-irix, and *-hpux.
> +  #
> +  # This substitution is performed only for cross-compilation in order
> +  # to avoid a mass-rebuild.  A separate PR will be submitted to
> +  # staging, not to be merged until after nixpkgs-22.05 branch-off,
> +  # which deletes this conditional and this comment.
> +  #
> +  preBuild = if stdenv.buildPlatform == stdenv.targetPlatform

I would appreciate a review of this line in particular.  I think of `libtool` as being a "compiler-like" package that has a `targetPlatform` but I'm not sure if nixpkgs thinks of it this way.  Please let me know if I should change this from build==target to build==host.

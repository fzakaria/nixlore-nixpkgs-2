From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchDebianPatch: allow patches without extensions
Date: Wed, 13 Sep 2023 15:54:36 +0000
Message-ID: <253661.rc1324735650@nixpkgs.nixlore.dev>
In-Reply-To: <253661.patch.06384612a772@nixpkgs.nixlore.dev>
References: <253661@nixpkgs.nixlore.dev> <253661.patch.06384612a772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253661#discussion_r1324735650
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdebianpatch/default.nix b/pkgs/build-support/fetchdebianpatch/default.nix
> @@ -1,8 +1,8 @@
>  { lib, fetchpatch }:
>  
>  lib.makeOverridable (
> -  { pname, version, debianRevision ? null, patch, hash,
> -    area ? "main", name ? "${patch}.patch" }:
> +  { pname, version, debianRevision ? null, patch, extension ? ".patch", hash,
> +    area ? "main", name ? "${patch}${extension}" }:

What if it would just require the full name of the patch

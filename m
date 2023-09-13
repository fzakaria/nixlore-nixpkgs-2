From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchDebianPatch: allow patches without extensions
Date: Wed, 13 Sep 2023 18:04:03 +0000
Message-ID: <253661.rc1324885842@nixpkgs.nixlore.dev>
In-Reply-To: <253661.rc1324735650@nixpkgs.nixlore.dev>
References: <253661@nixpkgs.nixlore.dev> <253661.rc1324735650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253661#discussion_r1324885842
X-GitHub-Login: nicoonoclaste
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

PS: Thanks for making me consider an API-breaking change, in the end I think that might be the best option.  ❤️

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchDebianPatch: allow patches without extensions
Date: Wed, 13 Sep 2023 18:02:20 +0000
Message-ID: <253661.rc1324884114@nixpkgs.nixlore.dev>
In-Reply-To: <253661.rc1324735650@nixpkgs.nixlore.dev>
References: <253661@nixpkgs.nixlore.dev> <253661.rc1324735650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253661#discussion_r1324884114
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

The thing is, there are 2 names involved: the one in Debian, and the one passed to `fetchpatch` (which ends up in the `/nix/store` path).  Currently, the required parameter is `patch`, with the Debian-side name being assumed to be `${patch}.patch`, and `name` defaulting to the same.

I guess we could/should just make an API-breaking change for `fetchDebianPatch`, since it was recently merged and only 4 derivations currently use it.  In that case, I'd go with leaving `patch` as required but make it include the extension.

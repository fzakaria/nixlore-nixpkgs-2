From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-7z-ng: add patch to zero-init `struct fuse_operations`
Date: Fri, 07 Apr 2023 19:17:00 +0000
Message-ID: <225180.rc1160911046@nixpkgs.nixlore.dev>
In-Reply-To: <225180.patch.e9cb831ee1bd@nixpkgs.nixlore.dev>
References: <225180@nixpkgs.nixlore.dev> <225180.patch.e9cb831ee1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225180#discussion_r1160911046
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-7z-ng/default.nix b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
> @@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
>      # Drop unused pthread library. pthread_yield()
>      # fails the configure.
>      ./no-pthread.patch
> +    # Zero-initialize unset fields of `struct fuse_operations` so that
> +    # garbage values don't cause segfault.

I suggest linking https://github.com/kedazo/fuse-7z-ng/pull/8 right into this comment. That way it will be easier to track the fate of the patch by others.

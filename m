From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: symlink compressed manpages deterministically
Date: Fri, 04 Dec 2020 08:28:54 +0000
Message-ID: <105818.rc535920329@nixpkgs.nixlore.dev>
In-Reply-To: <105818.rc535683167@nixpkgs.nixlore.dev>
References: <105818@nixpkgs.nixlore.dev> <105818.rc535683167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105818#discussion_r535920329
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -21,6 +21,7 @@ compressManPages() {
>  
>      # Point symlinks to compressed manpages.
>      find "$dir"/share/man/ -type l -a '!' -regex '.*\.\(bz2\|gz\)$' -print0 \
> +        | sort -z

That's correct. This script already uses `readlink` which also requires coreutils, so while I'm not sure where this dependency is specified I'm pretty sure it's already included.

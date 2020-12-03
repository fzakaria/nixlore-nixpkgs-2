From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: symlink compressed manpages deterministically
Date: Thu, 03 Dec 2020 22:15:19 +0000
Message-ID: <105818.rc535683167@nixpkgs.nixlore.dev>
In-Reply-To: <105818.patch.777cb35eb82b@nixpkgs.nixlore.dev>
References: <105818@nixpkgs.nixlore.dev> <105818.patch.777cb35eb82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105818#discussion_r535683167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -21,6 +21,7 @@ compressManPages() {
>  
>      # Point symlinks to compressed manpages.
>      find "$dir"/share/man/ -type l -a '!' -regex '.*\.\(bz2\|gz\)$' -print0 \
> +        | sort -z

I think this requires coreutils.

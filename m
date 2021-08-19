From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: compress-man-pages.sh: Do not attempt to compress .xz files
Date: Thu, 19 Aug 2021 21:07:05 +0000
Message-ID: <134881.rc692487509@nixpkgs.nixlore.dev>
In-Reply-To: <134881.patch.51f21e91e85a@nixpkgs.nixlore.dev>
References: <134881@nixpkgs.nixlore.dev> <134881.patch.51f21e91e85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134881#discussion_r692487509
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -9,7 +9,7 @@ compressManPages() {
>      echo "gzipping man pages under $dir/share/man/"
>  
>      # Compress all uncompressed manpages.  Don't follow symlinks, etc.
> -    find "$dir"/share/man/ -type f -a '!' -regex '.*\.\(bz2\|gz\)$' -print0 \
> +    find "$dir"/share/man/ -type f -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \

Shouldn't the `find` below be changed too?

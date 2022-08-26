From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 07:47:50 +0000
Message-ID: <188354.rc955759338@nixpkgs.nixlore.dev>
In-Reply-To: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r955759338
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,24 @@
> [...]
> +  # Returns:
> +  #  [
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/routed.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/rwhod.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/talkd.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/timed.h"
> +  # ]
> +  find = suffix: dir: (builtins.filter

I find it a bit too restrictive to search by suffix only, with a function named as generically as `find`, maybe rename to `findBySuffix` ?

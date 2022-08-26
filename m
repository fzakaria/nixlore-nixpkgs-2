From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 10:35:28 +0000
Message-ID: <188354.rc955908842@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc955759338@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc955759338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r955908842
X-GitHub-Login: MatthewCroughan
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

We're pretty limited to making this ergonomic though. With `builtins.match` we would force everyone to have to write regex. Then we can't have it be as easy as a shell `find ./. -name '*.h'` would be.

Either way, I've renamed it and added a more generic `find` function which is the same but operating on a `builtins.match` that you may like.

I've also renamed the suffix based function to `findSuffix`. Since this is `lib.filesystems.findSuffix`, so the "by" is explainable by the fact that it is in the `filesystems` namespace.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Tue, 30 Aug 2022 19:13:41 +0000
Message-ID: <188354.rc958842266@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc956008423@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc956008423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r958842266
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
> [...]
> +  # Returns:
> +  #  [
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/routed.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/rwhod.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/talkd.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/timed.h"
> +  # ]
> +  findSuffix = suffix: dir: (builtins.filter

> In my view, regexp is too complicated, and I don't want it.

I agree, regexes are too complicated, even such a simple one. Requires users to remember that it's `.*` and not `*` like with bash, it requires users to remember to prefix it with `.*`, it requires users to remember to escape the `.` with `\.`, but then actually also escape that within Nix so it becomes `\\.`. Also it requires users to know whether the regex needs to be terminated, should it be `^.*\\.h$` just in case? Not needed for Nix but it's really not super obvious.

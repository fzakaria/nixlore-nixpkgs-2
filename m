From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 07:47:51 +0000
Message-ID: <209063.rc1063972033@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063972033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

> aarch64, which is stuck on GCC 9 by default due to the libgcc_s issue.

Is there an issue or link for this?  The aarch64 failure; I know about [libgcc_s](https://github.com/NixOS/nixpkgs/blob/25edc476fd9fe1bd8bedf571d218ba4f27fb5a27/pkgs/development/libraries/glibc/default.nix#L36).  The holdback is in `all-packages.nix`, which takes forever to run `git blame` on (and many commits have touched that part).

I'm trying to reproduce the problem but I only have fast builders for `powerpc64le` and `x86_64`, so it will take a while before I hit whatever the problem is.

I'm pretty sure there is a much less invasive workaround.

If this truly is the reason for urgency (and PRs that copy-and-paste duplication of code their author admits to not understanding!) that should be mentioned prominently in the commit message.

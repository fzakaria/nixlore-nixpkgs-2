From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix paths for native compilation
Date: Fri, 25 Sep 2020 04:47:20 +0000
Message-ID: <98673.rc494744940@nixpkgs.nixlore.dev>
In-Reply-To: <98673.patch.30313a797d94@nixpkgs.nixlore.dev>
References: <98673@nixpkgs.nixlore.dev> <98673.patch.30313a797d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98673#discussion_r494744940
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -75,9 +75,9 @@ in stdenv.mkDerivation {
> [...]
>  
>            # Executable paths necessary for compilation (ld, as):
> -          "${lib.getBin stdenv.cc.cc}"
> -          "${lib.getBin stdenv.cc.bintools}"
> -          "${lib.getBin stdenv.cc.bintools.bintools}"
> +          "${lib.getBin stdenv.cc.cc}/bin"
> +          "${lib.getBin stdenv.cc.bintools}/bin"
> +          "${lib.getBin stdenv.cc.bintools.bintools}/bin"

In my tests, it looked like libgccjit would search through subdirs for binaries. At least that's what I was led to believe based on the `prefix` name in [the docs](https://gcc.gnu.org/onlinedocs/gcc/Directory-Options.html). Weirdly enough, it can find the `as` binaries on my macOS system, and I was pretty certain we tested gccemacs's ability to compile on a Linux machine also, with -B paths sans /bin.

I'm pretty sure your change results in the right directory names, but I'm a bit worried we may be flip-flopping between two solutions that only half fix the problem. Hrm. I can try this change on macOS later this weekend, can check if it continues working.

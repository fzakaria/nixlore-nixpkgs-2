From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 09:08:20 +0000
Message-ID: <181943.rc926441515@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc926147369@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc926147369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926441515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -111,9 +111,30 @@ let
> [...]
> +      # cases. As a result libc headers don't get found for cross case
> +      # and many modern features get disabled (libssp is used instead of
> +      # target-specific implementations and similar). More details at:
> +      #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
> +      #
> +      # We pick "/" path to effectively avoid sysroot offset and make it work
> +      # as a native case.
> +      "--with-build-sysroot=/"

> But `--with-build-sysroot=/` it Just Works and should be a no-op.

Let's hope so, because the new version of this PR is going to rebuild literally everything on Hydra. :astonished:

The old code and your original 4e70371 would send `build==host==target` through the `else` branch of [this if-then-else](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/configure.ac;h=446747311a6aec3c810ad6aa4190f7bd383b94f7;hb=HEAD#l2438).  Your latest dd12158 will send `build==host==target` through the `then` branch.  I've managed to convince myself that, for the `configureFlags` we use, those branches will both do the same thing as long as `sysroot_headers_suffix` is `""`.  I'm not really sure what "sysroot headers suffix" is for, I don't think I've ever encountered a system that used it.

That `if-then-else` block has been stable since gcc commit 0c90d48b346d, which was shipped in gcc 8.1.0.  So just to be totally completely sure:

@ofborg build gcc48 gcc49 gcc6 gcc7

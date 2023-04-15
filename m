From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 15 Apr 2023 18:39:50 +0000
Message-ID: <225963.c1509924363@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1509924363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I think I know what's going on here.

`glibc` needs `libgcc_s`, but that one dynamic library dependency has its own special codepath in glibc, shared by nothing else anywhere in the entire corpus of glibc/Linux-based software:

https://github.com/NixOS/nixpkgs/blob/2fee028681cd0caa48a2aeb75f5c42fd50e4f298/pkgs/development/libraries/glibc/default.nix#L70-L79

I think if `glibc` has a special case for `libgcc_s` then `autoPatchelf` is probably going to need one too.  It is a library dependency that can't be deduced by looking at ELF files.  This annoys me too, but it was the glibc developers' decision, not mine.

Edit: actually we might be able to use the `/nix/store` reference structure for this.  In other words:

- `glibc` doesn't have a `DT_NEEDED` for `libgcc_s`

but

- `nix-store -qR /nix/store/xxx-glibc/` *does* include `/nix/store/xxx-gcc-libgcc` because the path to `libgcc_s` is embedded in `glibc.so` (due to `user-defined-trusted-dirs`).

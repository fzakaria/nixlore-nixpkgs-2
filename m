From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Wed, 06 Dec 2023 18:40:45 +0000
Message-ID: <253892.c1843476897@nixpkgs.nixlore.dev>
In-Reply-To: <253892@nixpkgs.nixlore.dev>
References: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892#issuecomment-1843476897
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this commit broke emacs on macOS 10.14. The resulting binaries fail with

```
dyld: Symbol not found: _aligned_alloc
  Referenced from: /nix/store/n6wnda0r2bi5wr0pr16rgd46l8pmgvvi-emacs-nox-28.2/bin/emacs
  Expected in: /usr/lib/libSystem.B.dylib
```

I presume because they are now linking with a newer SDK that has the `aligned_alloc` symbol. See upstream bug: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=36172 and macports bug: https://trac.macports.org/ticket/61406

I was able to fix it with this overlay:

```nix
  emacs-nox = let
    inherit (final) lib stdenv;
  in prev.emacs-nox.overrideAttrs (old: {
    configureFlags = old.configureFlags ++ lib.optionals stdenv.isDarwin [
      "ac_cv_func_aligned_alloc=no"
      "ac_cv_have_decl_aligned_alloc=no"
      "ac_cv_func_posix_spawn_file_actions_addchdir_np=no"
    ];
  });
```

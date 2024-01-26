From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Fri, 26 Jan 2024 01:22:59 +0000
Message-ID: <239384.c1911260358@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1911260358
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at the `rustPlatform` issue. It’s picking up the wrong `stdenv` from `rust.envVars.setEnv`. The following patch makes it build, but I’m not sure it’s the correct solution.

Thank you very much @reckenrode!

I've thrown together [a branch](https://github.com/cpick/nixpkgs/tree/fix-wezterm) that contains your above fix and it's working well for me locally.  Do you have a thought on what may be a good way to try to get it (or something like it) merged?

### Dead ends

Some other dead ends I'd investigated in the last two days:
1. [Add Libsystem](https://github.com/cpick/nixpkgs/tree/fix-wezterm-buildinputs) to `buildInputs` [as mentioned above](https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1908687770).  This fixed the immediate build issue, but subsequent build errors popped up when it moved on to building the harfbuzz dependency:
    ```
    warning: harfbuzz@0.1.0: /nix/store/2dvpdf87yq40jdl6drbvqamszz85rb69-libcxx-16.0.6-dev/include/c++/v1/cfloat:78:5: error: <cfloat> tried including <float.h> but didn't find libc++'s <float.h> header.           This usually means that your header search paths are not configured properly.           The header search paths should contain the C++ Standard Library headers before           any C Standard Library, and you are probably using compiler flags that make that           not be the case.
    ```
    Presumably these could be fixed individually, but I took it as a strong indication that I was barking up the wrong tree.
1. [Use system libraries](https://github.com/cpick/nixpkgs/tree/fix-wezterm-no-vendor) so that the '*-sys' crates don't have to build their own. Again, this fixed the immediate build issue, but generated a link error:
    ```
    error: linking with `/nix/store/4mlkc25c87bl6yr4dvdklx2dy5nfj1fv-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
      |
      = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C"     PATH="/nix/store/brixixymy053gwrwlhji77baxzkhd3b4-r>
      = note: Undefined symbols for architecture x86_64:
                "___darwin_check_fd_set_overflow", referenced from:
                    _ssh_poll in liblibssh_rs_sys-63fdb3ba541a1ed7.rlib(poll.o)
              ld: symbol(s) not found for architecture x86_64
              clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
    ```
    Using a complicated set of `feature` arguments I think I could force libssh-rs to not vendor libssh, but likewise, feels like I'm going down the wrong path.

Ultimately, it would make sense if the whole reason the wezterm package was bumped to SDK 11.0 is because *something* it depends on needs it and these piecemeal workarounds aren't going to cut it.

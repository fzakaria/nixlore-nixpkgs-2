From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: remove link with build libcxxabi
Date: Mon, 07 Nov 2022 00:10:27 +0000
Message-ID: <185766.c1304936743@nixpkgs.nixlore.dev>
In-Reply-To: <185766@nixpkgs.nixlore.dev>
References: <185766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185766#issuecomment-1304936743
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something similar needs to be done for libcxx as well.

```
$ otool -L /nix/store/hr1i08bb3qjsqcklgap1s17d199587rj-libcxx-14.0.6/lib/libc++.1.0.dylib
/nix/store/hr1i08bb3qjsqcklgap1s17d199587rj-libcxx-14.0.6/lib/libc++.1.0.dylib:
        /nix/store/hr1i08bb3qjsqcklgap1s17d199587rj-libcxx-14.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
        /nix/store/5jl0l6bk1zad13mr5vw30675f2zwyvaz-libcxxabi-11.1.0/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
```

libc++ should link against its own version of libc++abi, but current links the version from the previous stage stdenv which built libc++.
Outputs built using the `llvmPackages_*.libcxxStdenv` links correctly to the selected version of both, but also transitively link to the wrong version.

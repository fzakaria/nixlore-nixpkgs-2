From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Fri, 12 May 2023 16:33:01 +0000
Message-ID: <229210.c1546004057@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1546004057
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to remove the bundled `ncurses` from `Libsystem` and use `ncurses.dev` from Nixpkgs when building `cctools-apple`. Unfortunately, the problem is now `ld64`. I was able to fix the missing `corecrypto` header files by adding `Libsystem` to `buildInputs`, but now I see errors like the following:

```console
ld64> In file included from /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/__hash_table:18:
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:321:9: error: no member named 'signbit' in the global namespace
ld64> using ::signbit;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:322:9: error: no member named 'fpclassify' in the global namespace
ld64> using ::fpclassify;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:323:9: error: no member named 'isfinite' in the global namespace
ld64> using ::isfinite;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:324:9: error: no member named 'isinf' in the global namespace
ld64> using ::isinf;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:325:9: error: no member named 'isnan' in the global namespace
ld64> using ::isnan;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:326:9: error: no member named 'isnormal' in the global namespace
ld64> using ::isnormal;
ld64>       ~~^
ld64> /nix/store/f8pjkgjvbgb1q5wsmpfyfb5v9s1l5354-libcxx-11.1.0-dev/include/c++/v1/cmath:327:7: error: no member named 'isgreater' in the global namespace; did you mean '::std::greater'?
ld64> using ::isgreater;
ld64>       ^~
```

Is it possible this is a problem with the default standard we're using to compile with? I know that there were changes involved in a compiler version or language standard at some point which removed common things from the global namespace (or how things were transitively included?). For example, I had a PR for a different project which failed to compile with GCC 12 because `array` was removed from a file's namespace and had to be explicitly included.

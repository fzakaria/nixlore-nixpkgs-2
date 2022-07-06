From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Wed, 06 Jul 2022 19:54:27 +0000
Message-ID: <179963.c1176638508@nixpkgs.nixlore.dev>
In-Reply-To: <179963@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#issuecomment-1176638508
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me with:
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/azahi/.cache/nixpkgs-review/pr-179963/build.nix
error: builder for '/nix/store/1lcqsmsvg5nmwmn3k97v7z4lb0xk43aw-jprofiler-13.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >     libc.musl-x86_64.so.1 -> not found!
       > setting interpreter of /nix/store/slqps7r122vj0hkbn26bxp6ydfc48qch-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       > searching for dependencies of /nix/store/slqps7r122vj0hkbn26bxp6ydfc48qch-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       >     libc.musl-x86_64.so.1 -> not found!
       > auto-patchelf: 3 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/slqps7r122vj0hkbn26bxp6ydfc48qch-jprofiler-13.0.2/bin/linux_musl-x64/libjphelper.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/slqps7r122vj0hkbn26bxp6ydfc48qch-jprofiler-13.0.2/bin/linux_musl-x64/libjprofilerti.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/slqps7r122vj0hkbn26bxp6ydfc48qch-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/1lcqsmsvg5nmwmn3k97v7z4lb0xk43aw-jprofiler-13.0.2.drv'.
error: builder for '/nix/store/q0ww717xgdjzlhck778093gwpaig9bmr-jprofiler-13.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >     libc.musl-x86_64.so.1 -> not found!
       > setting interpreter of /nix/store/rr1yxkc81m533jcc74crdxqbzha29v9v-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       > searching for dependencies of /nix/store/rr1yxkc81m533jcc74crdxqbzha29v9v-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       >     libc.musl-x86_64.so.1 -> not found!
       > auto-patchelf: 3 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/rr1yxkc81m533jcc74crdxqbzha29v9v-jprofiler-13.0.2/bin/linux_musl-x64/libjphelper.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/rr1yxkc81m533jcc74crdxqbzha29v9v-jprofiler-13.0.2/bin/linux_musl-x64/libjprofilerti.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/rr1yxkc81m533jcc74crdxqbzha29v9v-jprofiler-13.0.2/bin/linux_musl-x64/.jpnetcat-wrapped
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/q0ww717xgdjzlhck778093gwpaig9bmr-jprofiler-13.0.2.drv'.
error: 2 dependencies of derivation '/nix/store/ry3ac8vn3zmh7sfd1gfacnyfqgdj9bpa-review-shell.drv' failed to build
```

From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Mon, 27 Mar 2023 07:49:22 +0000
Message-ID: <222947.c1484665469@nixpkgs.nixlore.dev>
In-Reply-To: <222947@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#issuecomment-1484665469
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow CLion does not compile.
> 
> I have to check if it's linked to my changes or not.
> 
> ```
> $ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/damien/.cache/nixpkgs-review/rev-2a8770ab7681521d400a6f1f3a6555ae45b75059/build.nix
> error: builder for '/nix/store/z3prlqmf5jxjc3ii9z592rxh3yca47qn-clion-2022.3.3.drv' failed with exit code 1;
>        last 10 log lines:
>        > setting RPATH to: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
>        > setting interpreter of /nix/store/flw19zmv7rc8ji3w00knlrd9rbxnw12y-clion-2022.3.3/clion/bin/ninja/linux/x64/ninja
>        > searching for dependencies of /nix/store/flw19zmv7rc8ji3w00knlrd9rbxnw12y-clion-2022.3.3/clion/bin/ninja/linux/x64/ninja
>        >     libstdc++.so.6 -> found: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
>        > setting RPATH to: /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
>        > auto-patchelf: 1 dependencies could not be satisfied
>        > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/flw19zmv7rc8ji3w00knlrd9rbxnw12y-clion-2022.3.3/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
>        > auto-patchelf failed to find all the required dependencies.
>        > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
>        > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
>        For full logs, run 'nix log /nix/store/z3prlqmf5jxjc3ii9z592rxh3yca47qn-clion-2022.3.3.drv'.
> error: 1 dependencies of derivation '/nix/store/4wv7m6qw3gh4jrhv82aj67l5nbq6cic5-review-shell.drv' failed to build
> 1 package failed to build:
> jetbrains.clion
> 
> 16 packages built:
> bluej greenfoot jetbrains.datagrip jetbrains.gateway jetbrains.goland jetbrains.idea-community jetbrains.idea-ultimate jetbrains.jcef jetbrains.jdk jetbrains.mps jetbrains.phpstorm jetbrains.pycharm-community jetbrains.pycharm-professional jetbrains.rider jetbrains.ruby-mine jetbrains.webstorm
> ```

So I can build and run CLion against this branch, but for whatever reason when running nixpkgs-reviews, libcrypt is not found despite openssl being in the buildInputs.

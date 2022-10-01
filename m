From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Sat, 01 Oct 2022 06:52:45 +0000
Message-ID: <191192.c1264266966@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1264266966
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your example works for me as is on `x86_64-linux`:
```
nix-shell --run demo
+ clang -Wall -Werror -Wextra -fsanitize=address main.c
+ export NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE
+ NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE
+ clang -U_FORTIFY_SOURCE -Wall -U_FORTIFY_SOURCE -Werror -U_FORTIFY_SOURCE -Wextra -U_FORTIFY_SOURCE -fsanitize=address -U_FORTIFY_SOURCE main.c -U_FORTIFY_SOURCE
+ set +x
```

`clang` itself defines `clang/lib/Basic/Targets/OSTargets.cpp:    Builder.defineMacro("_FORTIFY_SOURCE", "0");` under asan: https://github.com/llvm/llvm-project/blob/main/clang/lib/Basic/Targets/OSTargets.cpp#L31-L32

That means `#undef` might be a bit too late as we already do double-define. I wonder if changing `pkgs/build-support/cc-wrapper/add-hardening.sh` would Just Work for you: `hardeningCFlags+=('-O2' '-U_FORTIFY_SOURCE' '-D_FORTIFY_SOURCE=2')`.

Another option would be to add `Builder.undefineMacro("_FORTIFY_SOURCE");` to `Basic/Targets/OSTargets.cpp` to turn it into warningless cleaner.

I'll try to look at it on `darwin` as well in a short while.

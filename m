From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Fri, 22 Jul 2022 01:19:28 +0000
Message-ID: <108496.c1192083379@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1192083379
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My program (`quick-lint-js`) successfully installs with Nix on Linux. However, due to this patch, the installed executable can't find `libstdc++.so.6`.

I don't know if this bug happens with other programs.

How should I work around this problem?

---

Notice how the `gcc-11.3.0-lib` runpath entry is missing from the executable after this patch:

Nixpkgs commit e1e0d5d51352ffcae90efb19063dd28a4949e9cc (after this patch was merged):

```
$ nix-shell -I ~/Projects/ -p quick-lint-js --run 'quick-lint-js --version'
quick-lint-js: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory

$ readelf -a "$(nix-shell -I ~/Projects/ -p quick-lint-js --run 'which quick-lint-js')" | egrep -i 'r(un)?path'
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/mhhlymrg2m70r8h94cwhv2d7a0c8l7g6-glibc-2.34-210/lib]
```

Nixpkgs commit de1ff46f80dfdf565a1c77086d22f3721181f01b (before this patch was merged):

```
$ nix-shell -I ~/Projects/ -p quick-lint-js --run 'quick-lint-js --version'
quick-lint-js version 2.6.0

$ readelf -a "$(nix-shell -I ~/Projects/ -p quick-lint-js --run 'which quick-lint-js')" | egrep -i 'r(un)?path'
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/xjmm9xg5sq47q63cbf447qalz9fmwp0v-gcc-11.3.0-lib/lib:/nix/store/mhhlymrg2m70r8h94cwhv2d7a0c8l7g6-glibc-2.34-210/lib]
```

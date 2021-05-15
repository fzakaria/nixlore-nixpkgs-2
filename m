From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 11:41:03 +0000
Message-ID: <122068.c841644686@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841644686
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, there where a lot of LLVM changes (`git diff 83d907fd760d9ee4f49b4b7e4b1c6682f137b573 13295e7f55237f7ca879f25d7c85816fdfc2bed5 pkgs/development/compilers/llvm/12/`) so I'm not sure which one of them moved the `cfi_blacklist.txt` file.

cc @Ericson2314 @sternenseemann @7c6f434c who might hopefully know more

Oh and just a quick FYI that Chromium will block `nixos-unstable` (I assume that is known and we can still fix it in `master` but IMO we shouldn't let it block the channel for too long - anyway, just as a quick reminder).

File diff:

`master`:
```
/nix/store/4wjfv8rk026d87vdk6y8rgv10qn1fdmk-compiler-rt-12.0.0/share
├── asan_blacklist.txt
├── cfi_blacklist.txt
├── dfsan_abilist.txt
├── hwasan_blacklist.txt
└── msan_blacklist.txt
```

`staging-next`:
```
/nix/store/r2gkz0aynpkl96hxvka919l3gjx0j4hx-compiler-rt-12.0.0/share
└── dfsan_abilist.txt
```

So `compiler-rt/gnu-install-dirs.patch` seems a likely candidate.

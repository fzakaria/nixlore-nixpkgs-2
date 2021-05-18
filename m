From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compiller mismatch, bootstrap is leaking into stdenv
Date: Tue, 18 May 2021 08:38:34 +0000
Message-ID: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a tech debt issue. ~~Would like to get some sort of confirmation that it is or the reasoning behind it.~~

#### Summary:
Glibc and other GCC dependencies are compiled using GCC8 (from bootstrap-tools)

#### Few commands to play around:
```bash
$ objdump -s --section .comment $(nix eval nixpkgs#stdenv.cc.libc.outPath --raw)/lib/ld-linux-x86-64.so.2
nix-repl> removeAttrs stdenv.cc.libc.stdenv.cc ["type"]
```

~~#### Quick fix:~~
~~Update bootstrap-tools~~

#### Proper fix:
Add additional stdenv stage to recompile gcc - something along the lines:
X -> Y -> final package set
The final package set has GCC from stage Y, GCC deps from stage X, no earlier stages may leak in. Stage X is supposed to be a stage4 or something very similar to it

~~I could easily prepare PR for "Quick fix" - but probably there is no point in doing so since it is too big of a change to be merged to 21.05. Right?~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123467

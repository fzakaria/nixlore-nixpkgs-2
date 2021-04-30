From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: Update Cargo hash
Date: Fri, 30 Apr 2021 18:26:11 +0000
Message-ID: <121278.c830279963@nixpkgs.nixlore.dev>
In-Reply-To: <121278@nixpkgs.nixlore.dev>
References: <121278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121278#issuecomment-830279963
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜  nixpkgs git:(master) git describe
18.09-beta-134050-g7ee53c0c4fe
➜  nixpkgs git:(master) ls /nix/store | grep cbindgen | xargs -n 1 -I % nix-store --delete /nix/store/%
finding garbage collector roots...
removing stale temporary roots file '/nix/var/nix/temproots/6986'
deleting '/nix/store/1z2fqdmck42ss138jkxcw6hhhblzcmg5-rust-cbindgen-0.18.0-vendor.tar.gz'
deleting '/nix/store/trash'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 9.62 MiB freed
finding garbage collector roots...
deleting '/nix/store/43advxh28l2zw1s00dvlyhh67rnbgngq-rust-cbindgen-0.18.0.drv'
deleting '/nix/store/trash'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 0.00 MiB freed
finding garbage collector roots...
deleting '/nix/store/wch46n16j468nid5s14fgr081aw1x4z1-rust-cbindgen-0.18.0-vendor.tar.gz.drv'
deleting '/nix/store/trash'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 0.00 MiB freed
finding garbage collector roots...
deleting '/nix/store/wphn5ml19s0ygk2j30prbnkfqrnhc3wp-rust-cbindgen-0.18.0'
deleting '/nix/store/trash'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 5.74 MiB freed
➜  nixpkgs git:(master) cat ~/.config/nix/nix.conf
substitute = false
➜  nixpkgs git:(master) nix repl
Welcome to Nix version 2.3.10. Type :? for help.

nix-repl> nixpkgs = import <nixpkgs> {}

nix-repl> nixpkgs.rust-cbindgen.cargoSha256
"sha256-uaeJmGEQHVSuILlYlJOHmRWWdN6FPvrHu6CbJyb60MY="

nix-repl> :b nixpkgs.rust-cbindgen
hash mismatch in fixed-output derivation '/nix/store/1z2fqdmck42ss138jkxcw6hhhblzcmg5-rust-cbindgen-0.18.0-vendor.tar.gz':
  wanted: sha256:1inhz8k2g6x0pg3zlgl5vrs9c5crhy9r8n5r42p5878hc6c8k9xr
  got:    sha256:1ycvbdgd50l1nahq63zi9yp3793smkswlwhsqjrmws5b1fqzv9w0
cannot build derivation '/nix/store/1zk69vzi6gq88hw3fcwskda4060v5clr-rust-cbindgen-0.18.0.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/1zk69vzi6gq88hw3fcwskda4060v5clr-rust-cbindgen-0.18.0.drv' failed

nix-repl>
```

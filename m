From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: Update Cargo hash
Date: Fri, 30 Apr 2021 18:19:26 +0000
Message-ID: <121278.c830276294@nixpkgs.nixlore.dev>
In-Reply-To: <121278@nixpkgs.nixlore.dev>
References: <121278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121278#issuecomment-830276294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce using `nix-build -A rust-cbindgen --check`, but it might not download sources again - idk.
```
❯ git describe
18.09-beta-134760-g7ee53c0c4fe
❯ git log --oneline  | head -n1
7ee53c0c4fe python2Packages.importlib-resources: use version 3.3.1 for python2
❯ NIX_PATH=nixpkgs=$(pwd) nix repl
Welcome to Nix version 2.3.10. Type :? for help.

nix-repl> pkgs = import <nixpkgs> {}

nix-repl> pkgs.rust-cbindgen.cargoSha256
"sha256-uaeJmGEQHVSuILlYlJOHmRWWdN6FPvrHu6CbJyb60MY="

nix-repl> :b pkgs.rust-cbindgen

this derivation produced the following outputs:
  out -> /nix/store/sygw5m6jha4qhi6mn8v3m2m1wyirnh31-rust-cbindgen-0.18.0

nix-repl> 
```

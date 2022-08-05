From: "TBS1996" <TBS1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failure to use the rusqlite rust crate - error: linking with `cc` failed: exit status: 1 (...) cannot find -lsqlite3: No such file or directory
Date: Fri, 05 Aug 2022 21:23:35 +0000
Message-ID: <185307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185307
X-GitHub-Login: TBS1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a rust project that uses rusqlite. I get the error when I write the "use rusqlite:: ...." line, but it compiles fine if i simply put it in the Cargo.toml file without using it.

The compilation error is quite lengthy but the first and last lines are most relevant:
https://pastebin.com/Gy1kHUSY
error: linking with `cc` failed: exit status: 1
....
....
  = note: /nix/store/rq6bh3qfrqnyqwik0w3q6w180zg3w2pa-binutils-2.38/bin/ld: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

### Steps To Reproduce
Steps to reproduce the behavior:
1.  add my packages that might be relevant in my default nix  config: cargo, cmake, gcc
2. clone the project i tried to run https://github.com/TBS1996/flash-tui
3. cargo run



### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
>
```

i havent used nix-shell, ive just edit the main config on nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185307

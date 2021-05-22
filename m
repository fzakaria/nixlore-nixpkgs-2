From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Sat, 22 May 2021 22:50:09 +0000
Message-ID: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by #123608

Example:
```console
$ nix-build -E '(import ./. {}).bash.writeScript "test" {} "echo Hello, world!"'
/nix/store/fxdsl25ggzg8j8ikyw6454mhxirsqzfp-test

$ /nix/store/fxdsl25ggzg8j8ikyw6454mhxirsqzfp-test
Hello, world!

$ nix-build -E '(import ./. {}).bash.writeScriptBin "test" {} "echo Hello, world!"'
/nix/store/8wa81g2kk2n5rk7vyfx9b7q45gkvi7b1-test

$ /nix/store/8wa81g2kk2n5rk7vyfx9b7q45gkvi7b1-test/bin/test
Hello, world!

$ nix-build -E 'let p = import ./. {}; in p.bash.writeScript "test" { packages = [ p.cowsay ]; } "cowsay Hello, world!"'
/nix/store/h8w0qk3v1dwzayj4ra6r32jlh7hja2b7-test

$ /nix/store/h8w0qk3v1dwzayj4ra6r32jlh7hja2b7-test
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
Note, enable "Hide whitespace changes" to see a more relevant diff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124080
base-commit: 7992c7e9c92a0b5a37ded2c6f6b527a5377046b3

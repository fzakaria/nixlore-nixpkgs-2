From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Give a more useful error message when running non-nix ELF binaries on NixOS
Date: Thu, 29 Dec 2022 03:45:50 +0000
Message-ID: <208187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208187
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ ./foo
bash: ./foo: No such file or directory
```
This error message is just awful.

We all know what the issue is and why this can't be made to work, but we *could* at least improve the error message by creating a stub ELF interpreter in the default location that just prints out an error message when called.

This would need to interact with modules like `nix-ld` appropriately, but seems doable enough.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208187

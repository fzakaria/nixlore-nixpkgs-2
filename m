From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval error in pkgs/build-support/coq/meta-fetch/default.nix
Date: Fri, 11 Feb 2022 18:24:15 +0000
Message-ID: <159308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159308
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to our investigation https://github.com/NixOS/nixpkgs/blob/f9e7ee3fab11164ad6fe85879b661f84a6453f31/pkgs/build-support/coq/meta-fetch/default.nix#L62-L65 seems to be invalid syntax.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix repl
```
```nix
let { version = "dev"; src = {}; }
```
```
error: attribute 'body' missing
```

### Expected behavior
No error.

### Additional context
I'm writing a parser for Nix and this breaks it. It is also the only occurrence of the `let {}` syntax.

### Notify maintainers
@CohenCyril @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159308

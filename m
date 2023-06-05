From: "majidaldo" <majidaldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compose rest of mkShell args
Date: Mon, 05 Jun 2023 15:53:06 +0000
Message-ID: <236106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236106
X-GitHub-Login: majidaldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/63701

Can mkShell be composed such that
```
let
  pkgs = import <nixpkgs> {};

  shell1 = pkgs.mkShell {
        env1 = "env1";
  };

  shell2 = pkgs.mkShell {
        env2 = "env2";
  };

  shell3 = pkgs.mkShell {
    inputsFrom = [ shell1 shell2 ];
  };
in shell3
```
gives shell3 with env1 and env2?

 i know standard advice would be to put `export envx = "envx" ` in `shellHook` but it's nicer to keep this information structured.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236106

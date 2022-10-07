From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 1.0a4 -> 0.24.0
Date: Fri, 07 Oct 2022 18:32:03 +0000
Message-ID: <194558.c1271935838@nixpkgs.nixlore.dev>
In-Reply-To: <194558@nixpkgs.nixlore.dev>
References: <194558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194558#issuecomment-1271935838
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a slight issue with this, in that it runs the _Python_ repl, not `hy`, though still with the packages.

What do you mean? `hy` binary should be available since I explicitly inject it to the environment:

```nix
{ pkgs ? import /home/thiagoko/Projects/nixpkgs { } }:

with pkgs;
mkShell {
  buildInputs = [
    (python39Packages.hy.withPackages (ps: with ps; [ hyrule requests ]))
  ];
}
```

```
✦ ~/tmp 6s
❯ nix-shell

~/tmp
nix-shell ❯ hy                                                                                                                                                                                                                             nix-shell
Hy 0.24.0 using CPython(main) 3.9.14 on Linux
=>
```

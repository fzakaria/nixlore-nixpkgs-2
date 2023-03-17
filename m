From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Fri, 17 Mar 2023 18:08:11 +0000
Message-ID: <221361.c1474221050@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474221050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just realizing that lazy tree's `builtins.filterPath` interface is _almost_ the function I'm proposing here. Comparing:

- `builtins.path` on normal paths, uses the entire absolute path (but in a string)
  ```
  nix-repl> builtins.path { path = ./lib; filter = path: type: builtins.trace path true; }
  trace: /home/tweagysil/antithesis/nixpkgs/lib/ascii-table.nix
  trace: /home/tweagysil/antithesis/nixpkgs/lib/asserts.nix
  ```

- `builtins.path` on lazy trees, uses the path relative to the lazy root:
  ```
  nix-repl> builtins.path { path = builtins.fetchTree { type = "git"; url = ./.; } + "/lib"; filter = path: type: builtins.trace path true; } 
  trace: /lib/ascii-table.nix
  trace: /lib/asserts.nix
  ```

- `builtins.filterPath` on any argument (works the same on normal paths and lazy paths), uses the relative path to the filter root:
  ```
  nix-repl> "${builtins.filterPath { path = ./lib; filter = path: type: builtins.trace path true; }}"                                         
  trace: /
  trace: /ascii-table.nix
  trace: /asserts.nix
  ```

- And this function, which does the same thing (also works on normal and lazy paths!), but actually presents it as a relative path (and doesn't allow you to filter out `/`, I think that's another bug in lazy trees):
  ```
  nix-repl> lib.sources.predicateFilter { src = ./lib; predicate = { subpath, ... }: builtins.trace subpath true; }
  trace: ./ascii-table.nix
  trace: ./asserts.nix
  ```

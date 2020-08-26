From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Wed, 26 Aug 2020 03:25:35 +0000
Message-ID: <96223.c680495943@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-680495943
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 What about this, updated version of patch?

````
$ nix repl ~/deve/nixpkgs
nix-repl> stdenv.targetPlatform.isStatic
false
nix-repl> pkgsMusl.stdenv.targetPlatform.isStatic
false
nix-repl> pkgsStatic.stdenv.targetPlatform.isStatic
true
````

This way, to add something specific to static build, change will be only in one place -- in derivation itself, without need to keep list in `pkgs/top-level/static.nix`. It will help out-of-tree derivations, too.

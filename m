From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccWithoutTargetLibc: link libgcc_s.so using -mnewlib if isPower
Date: Thu, 20 Jul 2023 03:38:27 +0000
Message-ID: <244406.c1643054614@nixpkgs.nixlore.dev>
In-Reply-To: <244406@nixpkgs.nixlore.dev>
References: <244406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244406#issuecomment-1643054614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ofborg appears to have died, I ran its tests myself:

```
nix-build --option substituters https://cache.nixos.org --option trusted-public-keys 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=' --arg pkgs 'import ./. {}' ./lib/tests/release.nix
```
...
```
/nix/store/m5r1dyiarcjb801db4cgj156hv4z73q6-nixpkgs-lib-tests
```

and

```
curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix;
GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
wc -l out-paths
```
...
```
214805 out-paths
```

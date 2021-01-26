From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk15-bootstrap: fix i686 build
Date: Tue, 26 Jan 2021 19:54:00 +0000
Message-ID: <101474.c767788461@nixpkgs.nixlore.dev>
In-Reply-To: <101474@nixpkgs.nixlore.dev>
References: <101474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101474#issuecomment-767788461
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that I missed the `openjfx15` commit to pull the correct dependency. It's required to build `openjdk15`, but not `openjdk15_headless`.

> FWIW, here is how things eventually fail here (x86_64 system), running `nix-build -E 'let pkgs = import ./. { overlays = []; }; in pkgs.pkgsi686Linux.openjdk15` while at the root of nixpkgs at commit [be4763a](https://github.com/NixOS/nixpkgs/commit/be4763a696daf2fcb75b91aa4b8533257e466579) (current tip of your branche) — similar things happen when I try `pkgsi686Linux.nixosTests.gerrit`, which appears to have the same list of to-build derivations:

With that commit in place your build command is fine and builds all jdks for me:
```shell
$ nix-build -E 'let pkgs = import ./. { overlays = []; }; in pkgs.pkgsi686Linux.openjdk15'
/nix/store/nryhys2rsqnfr8s4qix68z4pl64qfqc5-openjdk-15.0.1-ga
```

> So it actually fails building openjdk11. Maybe openjdk11 would require the same gcc8 override? That said, it could maybe also be due to my computer not having enough RAM to compile openjdk… though I haven't seen an OOM message in my logs so that'd be surprising.

Your build log does not mention any compile errors in it's output. The segfaults I was getting are reported pretty clearly, like the error log above. So the build build might have been killed/died due to resource exhaustion (disk space, RAM). I tested the `openjdk11` build again on three different machines (all with 8GB+ available RAM for the build) and they all succeeded. 

```
nix build --rebuild /nix/store/h79dsv5c8i12rpwkfk1h4nbgjb6ss20v-openjdk-headless-11.0.9+11.drv
error: --- Error -------------------------------------------------------------------------------------------------------- nix
derivation '/nix/store/h79dsv5c8i12rpwkfk1h4nbgjb6ss20v-openjdk-headless-11.0.9+11.drv' may not be deterministic: output '/nix/store/z6l51v5nvm4k05n2407mc600sxcd0rvw-openjdk-headless-11.0.9+11' differs
```

So I'm not sure what caused the build to fail for you :thinking:

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Mon, 15 Nov 2021 23:28:43 +0000
Message-ID: <142319.c969435209@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-969435209
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks --arg supportedSystems '[ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin"  ]'
this derivation will be built:
  /nix/store/56znv078bh2zl4rsn2nzh94kmxkmnccl-nixpkgs-release-checks.drv
building '/nix/store/56znv078bh2zl4rsn2nzh94kmxkmnccl-nixpkgs-release-checks.drv' on 'ssh://hexa@phoibe.cysec.de'...
copying 0 paths...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
checking Nixpkgs on aarch64-darwin
checking Nixpkgs on aarch64-linux
checking Nixpkgs on x86_64-linux
checking Nixpkgs on x86_64-darwin
copying 1 paths...
copying path '/nix/store/hhidjacyjh6lq9f58wqqkb91qgj4rya8-nixpkgs-release-checks' from 'ssh://hexa@phoibe.cysec.de'...
/nix/store/hhidjacyjh6lq9f58wqqkb91qgj4rya8-nixpkgs-release-checks
```
<s>Basic release checks WFM.</s>

Needed to rebase once more onto master, because the release checks only run after merging master.

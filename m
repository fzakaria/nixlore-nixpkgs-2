From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Thu, 20 Jul 2023 05:09:07 +0000
Message-ID: <244331.c1643204493@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-1643204493
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

semi-related, given the changelog, these might also need fixing:
```
rski@rski ~/C/n/nixpkgs ((e959b488))> rg "no-clobber"
pkgs/build-support/dotnet/make-nuget-source/default.nix
21:        cp --no-clobber '{}' $out/lib ';'

pkgs/build-support/setup-hooks/move-lib64.sh
17:        mv --no-clobber "$i" $prefix/lib

pkgs/build-support/docker/default.nix
780:    cp -R --no-clobber inputs/*/* image/

nixos/modules/services/networking/znc/default.nix
295:            cp --no-preserve=ownership --no-clobber ${cfg.configFile} ${cfg.dataDir}/configs/znc.conf
```

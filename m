From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: fixed compilation with opencv
Date: Thu, 29 Sep 2022 20:16:01 +0000
Message-ID: <193574.c1262765863@nixpkgs.nixlore.dev>
In-Reply-To: <193574@nixpkgs.nixlore.dev>
References: <193574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193574#issuecomment-1262765863
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review` and it failed, because of missing sources for `PixInsight`. I think this is normal, right?
```
$ nix-env --option system x86_64-linux -f /home/tobi/.cache/nixpkgs-review/rev-607dc0d5c33f3f1fc6cb2be5d0ef9cd22467e7bd/nixpkgs -qaP --xml --out-path --show-trace --meta
11 packages updated:
kdenlive kdenlive kdenlive kdenlive kdenlive mlt mlt mlt mlt pixinsight shotcut

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tobi/.cache/nixpkgs-review/rev-607dc0d5c33f3f1fc6cb2be5d0ef9cd22467e7bd/build.nix
error: builder for '/nix/store/gfigal184zc7l60mj988vpwavqz88yqc-PI-linux-x64-1.8.9-1-20220518-c.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >
       > ***
       > PixInsight is available from https://pixinsight.com/ and requires a commercial (or trial) license.
       > After a license has been obtained, PixInsight can be downloaded from the software distribution
       > (choose Linux 64bit).
       > The PixInsight tarball must be added to the nix-store, i.e. via
       >   nix-prefetch-url --type sha256 file:///path/to/PI-linux-x64-1.8.9-1-20220518-c.tar.xz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/gfigal184zc7l60mj988vpwavqz88yqc-PI-linux-x64-1.8.9-1-20220518-c.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/7a3qx789kfpm9mvjm1106iv46yvxj20w-pixinsight-1.8.9-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zfsig88l4arz09v26dm7l7ncca9w9mi-review-shell.drv' failed to build
3 packages marked as broken and skipped:
kdenlive libsForQt512.kdenlive libsForQt514.kdenlive

1 package failed to build:
pixinsight

7 packages built:
libsForQt5.kdenlive libsForQt5.mlt libsForQt512.mlt libsForQt514.mlt libsForQt5_openssl_1_1.kdenlive libsForQt5_openssl_1_1.mlt shotcut
```

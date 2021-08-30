From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neon: init at 2021-07-30
Date: Mon, 30 Aug 2021 15:30:25 +0000
Message-ID: <136130.c908441172@nixpkgs.nixlore.dev>
In-Reply-To: <136130@nixpkgs.nixlore.dev>
References: <136130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136130#issuecomment-908441172
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got an error running `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 136130"`  (after the rebase) I'll take a look later on today.

```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/sestrella/.cache/nixpkgs-review/pr-136130-1/build.nix
error: builder for '/nix/store/wsll5i829x83c18r06h6lgf5l2rnrbm2-maple.drv' failed with exit code 1;
       last 10 log lines:
       >
       > ERROR: cargoSha256 is out of date
       >
       > Cargo.lock is not the same in maple-vendor.tar.gz
       >
       > To fix the issue:
       > 1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the 'got: sha256:' value back into the cargoSha256 field
       >
       For full logs, run 'nix log /nix/store/wsll5i829x83c18r06h6lgf5l2rnrbm2-maple.drv'.
error: 1 dependencies of derivation '/nix/store/82y98qsg7dqd2cy48g0fnzvl5l2r92an-vimplugin-vim-clap-2021-08-30.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygdc7hbf6a46q94md76xhp0b4v58437b-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/136130

1 package failed to build:
vimPlugins.vim-clap
```

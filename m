From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustracer` fails to build on unstable
Date: Sat, 24 Apr 2021 17:07:34 +0000
Message-ID: <119155.c826123033@nixpkgs.nixlore.dev>
In-Reply-To: <119155@nixpkgs.nixlore.dev>
References: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155#issuecomment-826123033
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a weird issue when following the proceeding steps.

1. Start from a clear state by cleaning garbage
    `nix-garbage-collect -d`
2. Verify output indicates that racer artifacts were deleted
   ```
   deleting '/nix/store/q7cghj37km8w66x2q0llkrv0pfz705ci-racer-2.1.44.lock'
   deleting '/nix/store/pbsz2n9djswfwx3k33lr703adb1dbnj1-emacs-racer-20210307.243.drv'
   deleting '/nix/store/7ggs2smbgpbg5rgbycc7arawzsygjl8w-racer-2.1.44.drv'
   deleting '/nix/store/wsv74hr2c67a6cwglyzcgqam5zmy2qp6-racer-2.1.40-vendor.tar.gz.drv'
   deleting '/nix/store/cw3rvfs6lxa4l2zc9bxhfmccv0g3pdxk-racer-2.1.40-vendor.tar.gz'
   deleting '/nix/store/7d9cdqsvb0xql0z40xr77486f6r6113j-racer-recipe.drv'
   deleting '/nix/store/94s3lvxr4cc77a2zhnjbb8v7950f1wmf-racer-recipe'
   ```
3. Use the following override to try building version 2.1.44
   ```
   (rustracer.overrideAttrs (old: rec {
     version = "2.1.44";
     src = fetchFromGitHub {
       owner = "racer-rust";
       repo = "racer";
       rev = "v${version}";
       sha256 = lib.fakeSha256;
     };

     cargoSha256 = lib.fakeSha256;
   }))
   ```
4. Copy the hash in the error message into the `src.sha256` field
   Output:
   ```
   <snip>
   hash mismatch in fixed-output derivation '/nix/store/6283ibgj3asq4ljgxlwz981wz0634c5f-source':
     wanted: sha256:0000000000000000000000000000000000000000000000000000
     got:    sha256:0qvhvi6bkc0pj6qgfxh1wwrdslnpiwpgfcmk9mwnd903cj1ljv0j
   cannot build derivation '/nix/store/0vnlfjs8n2b9zapjjrpdwcpz8gdgyl0l-racer-2.1.44.drv': 1 dependencies couldn't be built
   ```
   New override:
   ```
   (rustracer.overrideAttrs (old: rec {
     version = "2.1.44";
     src = fetchFromGitHub {
       owner = "racer-rust";
       repo = "racer";
       rev = "v${version}";
       sha256 = "sha256:0qvhvi6bkc0pj6qgfxh1wwrdslnpiwpgfcmk9mwnd903cj1ljv0j";
     };

     cargoSha256 = lib.fakeSha256;
   }))
   ```
5. Re-attempt the build. It gives an error that `Cargo.lock` does not match the `Cargo.lock` from 2.1.40. It is not clear why it is comparing the `Cargo.lock` to the wrong version. The error message indicates that the solution is to use `lib.fakeSha256` as the `cargoSha256`, but this is already the case as can be seen in step 4.
   ```
   ERROR: cargoSha256 is out of date
   
   Cargo.lock is not the same in racer-2.1.40-vendor.tar.gz
   
   To fix the issue:
   1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
   2. Build the derivation and wait for it to fail with a hash mismatch
   3. Copy the 'got: sha256:' value back into the cargoSha256 field
   
   builder for '/nix/store/7ggs2smbgpbg5rgbycc7arawzsygjl8w-racer-2.1.44.drv' failed with exit code 1
   ```
I also tried placing the hash from step 4 into the cargoSha256 in case I misunderstood something, but this resulted in the same error message.

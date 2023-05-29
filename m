From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 04:20:24 +0000
Message-ID: <234716.c1566509646@nixpkgs.nixlore.dev>
In-Reply-To: <234716@nixpkgs.nixlore.dev>
References: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716#issuecomment-1566509646
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange that I got this:
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.clion
these 2 derivations will be built:
  /nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv
  /nix/store/rpjjscxvbdypg350lkmy54855950nqa0-clion-2023.1.3.drv
building '/nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv'...

trying https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   138  100   138    0     0    106      0  0:00:01  0:00:01 --:--:--   106
100  818M  100  818M    0     0  50.5M      0  0:00:16  0:00:16 --:--:-- 53.0M
error: hash mismatch in fixed-output derivation '/nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv':
         specified: sha256-fqan0YysXHyJo+HdTThw90di1Mk3jDGjdT/Tf1DPKDI=
            got:    sha256-tfPwsnCi7UeLJyVHwqRKK58wvnQNWpZchSSgHpos8ZE=
error: 1 dependencies of derivation '/nix/store/rpjjscxvbdypg350lkmy54855950nqa0-clion-2023.1.3.drv' failed to build
```
More interestingly, if I change the hash, I will receive this:
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.clion
this derivation will be built:
  /nix/store/qp12h6c2axmzb3dl5kqfc3zv9k0gyii9-clion-2023.1.3.drv
building '/nix/store/qp12h6c2axmzb3dl5kqfc3zv9k0gyii9-clion-2023.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz

gzip: stdin: invalid compressed data--format violated
tar: Unexpected EOF in archive
tar: Unexpected EOF in archive
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz
error: builder for '/nix/store/qp12h6c2axmzb3dl5kqfc3zv9k0gyii9-clion-2023.1.3.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz
       >
       > gzip: stdin: invalid compressed data--format violated
       > tar: Unexpected EOF in archive
       > tar: Unexpected EOF in archive
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz
       For full logs, run 'nix log /nix/store/qp12h6c2axmzb3dl5kqfc3zv9k0gyii9-clion-2023.1.3.drv'.
```

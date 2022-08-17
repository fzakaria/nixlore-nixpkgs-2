From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skipfish: init at 2.10b
Date: Wed, 17 Aug 2022 22:14:29 +0000
Message-ID: <184990.c1218542370@nixpkgs.nixlore.dev>
In-Reply-To: <184990@nixpkgs.nixlore.dev>
References: <184990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184990#issuecomment-1218542370
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes are not right:

```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/smancill/.cache/nixpkgs-review/pr-184990/build.nix --log-format bar-with-logs --max-jobs 1
Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch> trying https://gitlab.com/kalilinux/packages/skipfish/-/raw/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch
Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch>                                  Dload  Upload   Total   Spent    Left  Speed
Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch> 100  6100  100  6100    0     0   9950      0 --:--:-- --:--:-- --:--:--  9951
error: hash mismatch in fixed-output derivation '/nix/store/qirfdn66qndag1f073gz1p5452jh51jr-Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch.drv':
         specified: sha256-wTX7diK4GX2jJ5ZJJ+5CtPqIYH2BoqGfRMPwiHYYEss=
            got:    sha256-iv6nWVqH10Xc8fMTzU5O6vOZvmMb8kKt4oWQMN3Sn1I=
Fix-for-openssl> trying https://gitlab.com/kalilinux/packages/skipfish/-/raw/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-for-openssl-1.1.patch
Fix-for-openssl>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Fix-for-openssl>                                  Dload  Upload   Total   Spent    Left  Speed
Fix-for-openssl> 100  4009  100  4009    0     0   7601      0 --:--:-- --:--:-- --:--:--  7607
error: hash mismatch in fixed-output derivation '/nix/store/dlinx2ai4m49xs2d9r5axzq8ck2rz06s-Fix-for-openssl-1.1.patch.drv':
         specified: sha256-Ips8Dsj/RlZfp6uP4eahDGtdcbYGBbMG08Zl7yw+/TE=
            got:    sha256-O+ohldo6d2NqAfAeBp745kl6d1zebIfKLukA6kuS+3Q=
skipfish> trying https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/skipfish/skipfish-2.10b.tgz
skipfish>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
skipfish>                                  Dload  Upload   Total   Spent    Left  Speed
skipfish> 100  238k  100  238k    0     0   310k      0 --:--:-- --:--:-- --:--:--  310k
error: 2 dependencies of derivation '/nix/store/ib72lj5rx2kvdih0r04rrg4swhw4hsq2-skipfish-2.10b.drv' failed to build
error: 1 dependencies of derivation '/nix/store/llmprcz056wsxwrc47iyp9q0p0ss762s-review-shell.drv' failed to build
```

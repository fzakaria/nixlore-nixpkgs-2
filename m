From: "zarkone" <zarkone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Sat, 22 Aug 2020 10:36:10 +0000
Message-ID: <191128.c1246030431@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030431
X-GitHub-Login: zarkone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from https://nixos.wiki/wiki/Overlays:
```
If you don't know the hash, the first time, set:
sha256 = "0000000000000000000000000000000000000000000000000000";
then nix will fail the build with such an error message:
hash mismatch in fixed-output derivation '/nix/store/m1ga09c0z1a6n7rj8ky3s31dpgalsn0n-source':
wanted: sha256:0000000000000000000000000000000000000000000000000000
got:    sha256:173gxk0ymiw94glyjzjizp8bv8g72gwkjhacigd1an09jshdrjb4
```

the thing is that if `sha256` has less chars then required it will fail before hash check complaining about wrong format. But if it looks fine it will try to compare.

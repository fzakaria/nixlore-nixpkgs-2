From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 03 Mar 2021 18:20:22 +0000
Message-ID: <98030.c789952983@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-789952983
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamlwgriffiths, ah, this is a confusing history.

1. fetchpatch is not identical to fetchurl. The fetchpatch function reads the patch and strips the irrelevant information contained in it. Only after that stripping it calculates the hash.

    This is similar to removing the comments of a Python source code: the program runs the exact same way, but the hash of the source code changes.

    Therefore, the results of an independent "sha256 my-patch.diff" will not be the same as the Nix expects.

2. In Nixpkgs, we use the infamous *Trust On First Use* protocol. We put a fake hash sum and do a first try. The program will complain about a wrong hash and will provide you the "got" hash (tnis is the truly correct hash). Then you copy that got hash in the sha256 argument of fetchpatch.

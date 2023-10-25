From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking issue: by default packages aren't built with -fpie/ASLR support
Date: Wed, 25 Oct 2023 16:54:43 +0000
Message-ID: <205031.c1779684501@nixpkgs.nixlore.dev>
In-Reply-To: <205031@nixpkgs.nixlore.dev>
References: <205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205031#issuecomment-1779684501
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've attempted to combine all PIE-related patches into a single branch, which can be found here:
 https://github.com/NixOS/nixpkgs/compare/master...chivay:nixpkgs:pie-hardening-work

The only problem I've encountered is with Golang -  when compiled with PIE against glibc, binaries end up linked with ld.so from at a standard path i..e "/lib" instead of "/nix/store", thus they're unusable.

Apart from that, I'm happy to report that everything seems to work without any issues (at least in my configuration).

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sun, 04 Sep 2022 21:29:36 +0000
Message-ID: <185297.c1236418747@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1236418747
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, `checking the name lister (/nix/store/2z3fkfy273yqg2ylxyybvly0dks1nlby-bootstrap-stage0-clang-wrapper-11.1.0/bin/nm -B) interface... yes`, but that `nm` does not support `-B` option. That's a `binutils`'s configure bug. I'll stare at it a bit more to see where `-B` slips in.

Do you know where `nm` comes from in `bootstrap-stage0` on darwin? At least on Linux `llvmPackages_11.llvm` does have `nm -B` flag support. In my environment `ld -v` from bootstrap tools says it's something called `ld64-530`.  ttps://opensource.apple.com/source/ld64/ld64-530/src/ld/ld.cpp.auto.html says it's from 2011.

Could it be that it's an ancient `llvm` version?

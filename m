From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: LLVM 15.0.7 on macOS
Date: Mon, 10 Apr 2023 15:59:37 +0000
Message-ID: <225573.c1501989143@nixpkgs.nixlore.dev>
In-Reply-To: <225573@nixpkgs.nixlore.dev>
References: <225573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225573#issuecomment-1501989143
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report.

I cannot reproduce this on `master` (fc6da83c94885b34a2691809d0afedf0711c19be) and I recall us ["fixing"](https://github.com/NixOS/nixpkgs/blob/f0a2e06ad29cac466635d746178c11b828e50224/pkgs/development/compilers/llvm/15/llvm/default.nix#L100) this particular issue.

Can you please post the nixpkgs versions  you are using (i.e. something like `nix eval --expr "(import <nixpkgs> {}).lib.version" --impure`) or perhaps the `.drv`s of `llvmPackages_15.llvm` that you end up trying to build?

Also, are you using any special nixpkgs config options/overlays/etc? (I believe `llvmPackages_15.llvm` from `unstable` and `22.11` is in `cache.nixos.org` and should just get substituted)

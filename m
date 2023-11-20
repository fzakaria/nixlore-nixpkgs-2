From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Mon, 20 Nov 2023 21:58:16 +0000
Message-ID: <241692.c1819870458@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1819870458
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nickel (a Rust project with some c++ deps) is failing to link some really basic symbols like `"operator new(unsigned long)"` after the upgrade to LLVM 16 on Darwin (https://github.com/NixOS/nixpkgs/issues/268777). Any advice on what to look for? I'm looking at the `NIX_DEBUG=1` output and it does appear to be linking with `libcxx`/`libcxxabi` so I'm not sure what else to check for.

Edit: **Solved.** If anyone runs into this, here's the tracking issue and workaround: https://github.com/NixOS/nixpkgs/issues/166205

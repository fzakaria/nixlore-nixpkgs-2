From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Tue, 04 Jan 2022 10:09:38 +0000
Message-ID: <152944.c1004677654@nixpkgs.nixlore.dev>
In-Reply-To: <152944@nixpkgs.nixlore.dev>
References: <152944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944#issuecomment-1004677654
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've tested all LLVM versions again: `llvmPackages_*.llvm` `llvm-config`'s output hasn't changed to before this PR, `pkgsCross.*.llvmPackages_*.llvm`'s `llvm-config-native`'s output is identical to the former, except for the host LLVM triple (naturally) and the list of system libs. Since the missing system lib is always `-ltinfo`, I suspect this is related to the `ncurses` cross issue we have been working around and could be addressed with that in the future.

LLVM 5 has discrepancies in the output, listing less components than the native build, but I suppose this is a genuine LLVM cross compilation issue only present in the oldest LLVM version we ship, so I don't think it's worth fixing for now.

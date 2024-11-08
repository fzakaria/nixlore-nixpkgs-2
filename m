From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Fri, 08 Nov 2024 14:01:53 +0000
Message-ID: <220595.c2464841682@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-2464841682
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin should be a lot easier to handle since https://github.com/NixOS/nixpkgs/pull/346043 was merged, but I would also advocate for rejecting this PR. As part of that work, I made Darwin mostly build LLVM using the LLVM bootstrap. Once @emilazy’s and @paparodeo’s work to increase the minimum SDK and update Darwin to clang 19 lands, I plan to finish that work on the LLVM bootstrap. Darwin will build LLVM using LLVM bintools including the linker (LLD). Having to build clang again to use ld64 for the rest of the Darwin bootstrap doesn’t make sense.

One change I would support (because it affects Darwin cross-compilation) is making clang try `<target-prefix>-ld` first before trying `ld` unprefixed, especially when `-target` is specified. That would allow https://github.com/NixOS/nixpkgs/commit/3e5acdacdd54b1c8d9c254d6cc722cef7b01aef8 to be reverted.

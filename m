From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Tue, 30 Nov 2021 13:04:04 +0000
Message-ID: <147964.c982616526@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-982616526
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 8.10.7 on aarch64-darwin used LLVM 9 in the past, a version which doesn't support `aarch64-darwin` fully. As a result shell environments were broken (<https://github.com/NixOS/nixpkgs/issues/147739>). It seems it was working before *purely by accident* before, maybe because a combination of clang 11 and LLVM 9 ended up getting used in the derivation build environment (which is different from the shell environment).

I feel like it might work properly if we use LLVM 11 and clang 11, but this is just a theory at this point. I don't want to ship something I'm not confident in, especially as I (or @NixOS/haskell for that matter) for that matter can do very little to respond to issues or even fix them.

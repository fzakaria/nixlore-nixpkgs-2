From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Mon, 14 Nov 2022 12:42:47 +0000
Message-ID: <199664.c1313632348@nixpkgs.nixlore.dev>
In-Reply-To: <199664@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#issuecomment-1313632348
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lblasc 
> About the llvm compatibility, rust 1.65 should work on >=LLVM13, if I'm not mistaken rust upstream is not doing extensive testing on older LLVM versions, in past mismatched LLVM versions between nix and upstream caused some strange build and runtime issues in our monorepo which contains workspace with 80+ crates. That's the only argument I can provide, but sure LLVM14 should work just fine, maybe we can update afterwards.

I'd prefer using the current LLVM14 for now if #194634 cannot be merged in the near future. While rust 1.65.0, which is a big update, will be required for more and more crates targeting latest stable compiler, this PR would block all of them.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 08:00:46 +0000
Message-ID: <231960.c1547374144@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547374144
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lld` cares about the order in which flags are passed? Other than the obvious later-flags-override-earlier flags? Why? That sounds crazy.

Correct, because this is the Windows driver for LLD which switches the whole parsing in a Windows-style.

> [Also](https://github.com/llvm/llvm-project/blob/794b58b467de9989fa68b7d23792512e2d338e7c/lld/tools/lld/lld.cpp#L23-L24),
> 
> ![lld-warning](https://user-images.githubusercontent.com/54836058/238273045-f60b837d-7b70-40e9-adb0-32b32d7633e3.png)
> 
> Does not inspire confidence. I don't think LLVM wants us to be adding new uses of this. If they did, they would fix the wacky flag-ordering constraint.

We can invoke `lld-link` instead directly. The whole problem is that the whole universe (maybe just Rust?) expects to use that API: https://github.com/rust-lang/rust/blob/0bcfd2d96efe7a2cb5205c3af1b9eea17423fe65/src/tools/lld-wrapper/src/main.rs#L70-L85

I'm not sure this is tractable for the near future to fix everyone doing it wrong at the moment.

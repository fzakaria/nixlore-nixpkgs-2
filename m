From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: support cross-compiling TemplateHaskell with GHC via -fexternal-interpreter
Date: Mon, 14 Aug 2023 10:32:50 +0000
Message-ID: <248979.c1677079334@nixpkgs.nixlore.dev>
In-Reply-To: <248979@nixpkgs.nixlore.dev>
References: <248979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248979#issuecomment-1677079334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the most enlightening comment I encountered: https://gitlab.haskell.org/ghc/ghc/-/issues/21767#note_441415

That bug describes basically the final obstacle I hit.

Here's the part of that comment which, when I read it, caused me to suddenly realize that this was not going to be a weekend project:

> Now aarch64 has limit on how far you can relocate calls relative to the program counter. And at the time we try to relocate (patch the machine instructions we loaded into memory) the address to the target symbol we notice that it's too large, and we can't patch the relevant instruction (not enough bits to encode the address difference) and hit the assertion.

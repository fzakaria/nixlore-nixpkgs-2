From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: ensure 16-byte alignment for allocations
Date: Sat, 20 Nov 2021 23:26:21 +0000
Message-ID: <146817.c974726006@nixpkgs.nixlore.dev>
In-Reply-To: <146817@nixpkgs.nixlore.dev>
References: <146817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146817#issuecomment-974726006
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No we shouldn't. `jemalloc`'s design is a feature, not a bug. I'm now on jemalloc's side and I think clang's assumption is instead incorrect.

The divergence here is about how to understand the sentence from C17, 7.22.3. There is already an proposal rephrasing it and making it clear that 8-byte allocation CAN result in only 8-byte alignment, not 16-byte-aligned. It also mentions that forcing `jemalloc` to have 16-byte alignment will significantly slow down its performance.
http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2293.htm

This N2293 is already accepted in [the latest working draft](http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2731.pdf), and should be present in the next C2x standard. Clang should eventually change to support it.

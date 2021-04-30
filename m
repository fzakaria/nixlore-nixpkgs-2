From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: use latest Rust
Date: Fri, 30 Apr 2021 20:05:52 +0000
Message-ID: <121290.c830351197@nixpkgs.nixlore.dev>
In-Reply-To: <121290@nixpkgs.nixlore.dev>
References: <121290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121290#issuecomment-830351197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sooo... It's not that easy. It fails because of an old version of packed_simd, which references stuff that was removed from the standard library (because the underlying LLVM feature was removed). However, the Firefox source code also has this dependency, but it seemingly doesn't attempt to compile it. I found an upstream commit upgrading the dependency, but I'm not sure if it will get ported to the ESR branch. I can't really find the source repository for the ESR branch and Thunderbird anywhere, so it's a bit hard to see what will go into the next release.
For now I suppose we have to leave Thunderbird at Rust 1.45 until they backport the fix(es) or there is a new major release.

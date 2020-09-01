From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: enable static library build
Date: Tue, 01 Sep 2020 10:27:40 +0000
Message-ID: <96556.c684744975@nixpkgs.nixlore.dev>
In-Reply-To: <96556@nixpkgs.nixlore.dev>
References: <96556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96556#issuecomment-684744975
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtojnar @danieldk please leave a comment explaining your thumbs-down reaction. Sascha has taken the effort to improve Nixpkgs, so the least you could do is explain in a few words why this might not be the right solution. Thank you.

My apologies @saschagrunert , I didn't intend to be rude.

I have encountered some cases before where Nix derivations were installing static libraries, leading to other derivations linking to the static library rather than the dynamic library (the most recent case I encountered was `sortmerna` linking statically against `rocksdb`). When static libraries are not installed by default, it makes it much easier to detect or avoid such cases.

To me, our default (outside some language ecosystems such as Rust and Go) is dynamic linking and `dontDisableStatic` is provided as an escape hatch that people can use to enable building of static libraries. This will become confusing if certain derivations have the opposite behavior.

Of course, there may be some specific use case for `libseccomp` that I missed.

Sorry again @saschagrunert , you contributions are very much appreciated :+1: .

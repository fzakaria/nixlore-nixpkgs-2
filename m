From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 16 Sep 2020 20:22:34 +0000
Message-ID: <92708.c693644637@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-693644637
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting one - libjpeg is a pretty central package, and people like to limit weirdness. Seeing as this is a _header_ change, might it be possible to dig into `libjpeg.src` and extract the required files for just this package's use (perhaps by giving it to a `runCommand ... "cp include/some_header.h $out/include/"`-style derivation)?

Also, with `freeimage` itself being a library, what do you mean by _requires_ these headers? Does it require these headers just at `freeimage` build-time, or at build-time of a program _using_ `freeimage`?

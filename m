From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix cross-compilation and add test
Date: Tue, 31 May 2022 11:01:57 +0000
Message-ID: <175317.c1141987082@nixpkgs.nixlore.dev>
In-Reply-To: <175317@nixpkgs.nixlore.dev>
References: <175317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175317#issuecomment-1141987082
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, on `x86_64-darwin` the generated wrapper is a `Mach-O 64-bit x86_64 executable`, and on `aarch64-darwin` it's a `Mach-O 64-bit arm64 executable` (according to `file`)... from which I gather that cross-compilation just isn't working on darwin builders?

Also the non-cross tests apparently fail on `aarch64-darwin`, probably because we're compiling the envcheck program with gcc. ~Let's try making it a shell script instead.~ (that won't work because shebang scripts don't get the right `$0`) Let's try `cc` instead.

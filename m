From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 10:04:48 +0000
Message-ID: <153441.c1004673940@nixpkgs.nixlore.dev>
In-Reply-To: <153441@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#issuecomment-1004673940
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # $(nix-build . -A llvmPackages_13.clang.cc --no-out-link)/bin/clang -target arm64e-apple-darwin test.c -c -o test_arm64e.o
> # $(nix-build . -A llvmPackages_13.clang.cc --no-out-link)/bin/clang -target arm64-apple-darwin test.c -c -o test_arm64.o  
> # $(nix-build . -A llvmPackages_13.clang.cc --no-out-link)/bin/clang -target x86_64-apple-darwin test.c -c -o test_x86_64.o
> # lipo -create test_arm64.o test_arm64e.o test_x86_64.o -output test.a 
> # file test.a
> test.a: Mach-O universal binary with 3 architectures: [x86_64:\012- Mach-O 64-bit x86_64 object, flags:<|SUBSECTIONS_VIA_SYMBOLS>] [arm64:\012- Mach-O 64-bit arm64 object, flags:<|SUBSECTIONS_VIA_SYMBOLS>] [arm64e (caps: 0x2):\012- Mach-O 64-bit arm64e 00) object, flags:<|SUBSECTIONS_VIA_SYMBOLS>]
> ```
That's much better! I got confused why it didn't like my `-arch` logic.

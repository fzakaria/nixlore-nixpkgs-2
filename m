From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Tue, 12 Sep 2023 16:15:14 +0000
Message-ID: <253711.c1716029493@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1716029493
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like rapidgzip fails to build on aarch64 (linux and macos).
> 
> aarch64-darwin (macos):
> 
> ```
> ImportError: dlopen(/nix/store/fgphq7pj71vnqqmiq48rdfpjlbpypk37-python3.10-rapidgzip-0.10.1/lib/python3.10/site-packages/rapidgzip.cpython-310-darwin.so, 0x0002): symbol not found in flat namespace '_decode_huffman_code_block_stateless'
> ```
> 
> aarch64-linux:
> 
> ```
> /nix/store/xdis0phkdhs194808s9mhnq3yag99y81-binutils-2.40/bin/ld: build/temp.linux-aarch64-cpython-310/external/isa-l/igzip/igzip_decode_block_stateless_01.obj: error adding symbols: file in wrong format
> ```
> 
> If that's by design, please specify the incompatibility in the `meta.platforms` attribute on rapidgzip.

I have fixed this problem upstream for now by disabling compilation with ISA-L on aarch64. I was only able to test the pip installation on a Raspberry PI with Linux and it works there. It should also work for aarch64 macOS and via Nix. This makes it quite a bit slower on aarch64 but it will take me a bit longer to get ISA-L to build on aarch64 and set up a Github actions with aarch64 qemu or something like that.

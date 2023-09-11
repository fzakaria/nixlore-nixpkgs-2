From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Mon, 11 Sep 2023 15:34:42 +0000
Message-ID: <253711.c1714129581@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1714129581
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like rapidgzip fails to build on aarch64 (linux and macos).

aarch64-darwin (macos):
```
ImportError: dlopen(/nix/store/fgphq7pj71vnqqmiq48rdfpjlbpypk37-python3.10-rapidgzip-0.10.1/lib/python3.10/site-packages/rapidgzip.cpython-310-darwin.so, 0x0002): symbol not found in flat namespace '_decode_huffman_code_block_stateless'
```


aarch64-linux:
```
/nix/store/xdis0phkdhs194808s9mhnq3yag99y81-binutils-2.40/bin/ld: build/temp.linux-aarch64-cpython-310/external/isa-l/igzip/igzip_decode_block_stateless_01.obj: error adding symbols: file in wrong format
```

If that's by design, please specify the incompatibility in the `meta.platforms` attribute on rapidgzip.

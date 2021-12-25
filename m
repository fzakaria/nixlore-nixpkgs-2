From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Sat, 25 Dec 2021 20:45:47 +0000
Message-ID: <125198.c1001071168@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-1001071168
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing a quick read through of patches made on non-test files and I think I only see 2 things:
- MIME type https://github.com/NixOS/nixpkgs/blob/093aa2f95fba0c42c03f158d283793681697ac42/pkgs/development/compilers/go/2-dev.nix#L81
- `net/{lookup,port}` https://github.com/NixOS/nixpkgs/blob/384d9fe3666cfb2bf87a3de54a17e443edceaf80/pkgs/development/compilers/go/2-dev.nix#L121-L122
- SSL certs (per @endocrimes above)

I went through history and seems like the [first ever SSL patching were done in 1.7](https://github.com/NixOS/nixpkgs/commit/db7adbf69c3536fedb0177709985abeab3a5f3b4#diff-8e2d83168ca7efe6883a2e82a01789ec67f4b23119727a96d17684b4b6e59c0b), which is understandable as [upstream hard-coded the paths](https://github.com/golang/go/blob/release-branch.go1.7/src/crypto/x509/root_unix.go#L15-L19).

However, [starting 1.9, upstream supports overriding the paths through `SSL_CERT_{FILE,DIR}`](https://github.com/golang/go/blob/release-branch.go1.9/src/crypto/x509/root_unix.go#L24-L32) and still does on `HEAD`. At glance, this seems to be sufficient for what we need, though I have not made attempts so feel free to go ahead if anyone has picked up interest in this.

As for MIME Type and `net/{lookup,port}`, I don't see immediate solution from upstream to remove our path patching, so maybe we can propose to golang upstream for a configurable approach?

P.S. — I'm realizing that there are more non-test patches that we make, such as [`GO_NO_VENDOR_CHECKS`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/go_no_vendor_checks.patch) and [`GOTOOLDIR`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/remove-tools-1.11.patch). Please treat the above list as non-exhaustive, though I'd be happy to lend eyes and hands if we'd like to make a list for documentation / investigation purposes.

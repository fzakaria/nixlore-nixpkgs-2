From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Mon, 23 Feb 2026 22:08:29 +0000
Message-ID: <123095.c3947597639@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-3947597639
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact `x86_64-linux` bootstrap is probably not native but runs beginning of bootstrap using 32-bit bootstrap and then cross-compiles it to 64-bits. 64-bit bootstrap from hex0 is at best in development but definitely nothing released.

That's also wrong, if you read the bootstrap code we bootstrap from the AMD64 seed for stage0-posix, which then lets us natively bootstrap in 64-bit only, as far as I'm aware. See https://github.com/NixOS/nixpkgs/blob/443a16aecf6bd020a82c8f6ca1149d82f3d76df0/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix#L15, where we use the AMD64 seed, and further throughout the package set, primarily in #469294 .

From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Wed, 28 Oct 2020 18:00:31 +0000
Message-ID: <101956.c718109895@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-718109895
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thought on this, is it possible that this derivation is just missing the `buildInput` for those `gcc-X.Y.Z-lib` paths, so they're not accessible at build time?  If so, then I would argue the statement [we use a wrapper script that sets up the right environment variables so that the compiler and the linker just "work"](https://github.com/NixOS/nixpkgs/blob/a5f5d020c69c22ddc6be48123ef4d30fd262c403/pkgs/build-support/cc-wrapper/default.nix#L4) seems at worst incorrect, and at best misleading.

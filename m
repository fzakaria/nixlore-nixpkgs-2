From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix build on musl platforms
Date: Mon, 22 Feb 2021 07:57:42 +0000
Message-ID: <112096.c783171542@nixpkgs.nixlore.dev>
In-Reply-To: <112096@nixpkgs.nixlore.dev>
References: <112096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112096#issuecomment-783171542
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh, that's a gcc build failure. Looks like the x86_64-musl cross toolchain has broken since I opened this. I'll look into that.

Still, this should immediately fix some other platforms which currently can't build nix, and it will be needed on x86_64-musl as well once the toolchain is working again.

Give one of these a try (they should be easy on the CPU as these toolchains are in the cross-trunk cache):
@ofborg build pkgsCross.musl-power.nix pkgsCross.aarch64-multiplatform-musl.nix

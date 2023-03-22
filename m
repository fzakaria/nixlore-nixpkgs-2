From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ImageMagick: Silence flood of deprecation warnings from GCC
Date: Wed, 22 Mar 2023 06:23:50 +0000
Message-ID: <195766.c1478981292@nixpkgs.nixlore.dev>
In-Reply-To: <195766@nixpkgs.nixlore.dev>
References: <195766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195766#issuecomment-1478981292
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this PR, and I think there's something dodgy about the way nixpkgs is using `--with-gcc-arch` that should be fixed instead of patching `configure` as this PR does.

Per [the relevant documentation](https://www.gnu.org/software/autoconf-archive/ax_gcc_archflag.html), the `--with-gcc-arch` flag here drives `-mtune`, not `-march` as one might assume (ImageMagick is calling this macro with `[yes]`). The values recognized by `-mtune`, as was previously noted in #125150, do not include `aarch64`, and now it appears that `x86-64` is also deprecated.

The `--with-gcc-arch`-using code seems to have been copied over from the ImageMagick 6 file, in which it was added nine years ago in https://github.com/NixOS/nixpkgs/commit/6f538863607474fd09895723abae62198264bb5c. However, the use of the `AX_GCC_ARCHFLAG` macro in ImageMagick was switched from `[no]` to `[yes]` in https://github.com/ImageMagick/ImageMagick/commit/c7329a2a3e638d986afea6c32abf2ac29fb2d554 *eight* years ago, meaning that when our illustrious elder wrote that `arch` code it actually did affect `-march` and not `-mtune`.

I think the right thing to do here is drop the `arch` declaration and replace the `lib.withFeatureAs` line with a constant `"--without-gcc-arch"` or `"--with-gcc-arch=generic"`; I'm not sure which is better.

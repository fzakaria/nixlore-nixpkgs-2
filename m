From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 09 Mar 2022 04:41:53 +0000
Message-ID: <161158.rc822281163@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc822256603@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc822256603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r822281163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -93,6 +93,10 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  mips64el-linux-gnuabin32      = platforms.mips64el-linux-gnuabin32;
> +  mips64el-linux-gnuabi64       = platforms.mips64el-linux-gnuabi64  // { rustc.config = "mips64el-unknown-linux-gnuabi64"; };

If you don't have it, rust won't ~~build~~ bootstrap!

With the change above and #162070 (which the reviewer marked-as-draft pending merge of this PR), rust bootstraps very nicely on mips64el.  This means that you can `nix-env -iA rustc` on a mips64el host, without having to rely on another platform to cross-compile it for you.

See also: https://doc.rust-lang.org/rustc/platform-support.html (Tier 2).

Unfortunately rustc does not provide a bootstrap tarball for `mips64el-linux-gnuabin32`.  That is why line 96 does not have a `// { rustc.config = ... };`

I think it can cross-compile to it as a buildPlatform however ~~(need to double-check this)~~.  Yes, you can `nix-build -A pkgsCross.mips64el-linux-gnuabin32.rustc`.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 09 Mar 2022 05:16:57 +0000
Message-ID: <161158.rc822293863@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc822256603@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc822256603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r822293863
X-GitHub-Login: Ericson2314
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

Now that `platforms.nix` doesn't contain `config` or similar, I think you will want to put that in this file, right? That's why I mentioned *moving* them over.

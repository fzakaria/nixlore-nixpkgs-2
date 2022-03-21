From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Mon, 21 Mar 2022 08:44:41 +0000
Message-ID: <161158.rc830864445@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc830671485@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc830671485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830864445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -93,6 +93,26 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  # MIPS ABI table transcribed from here: https://wiki.debian.org/Multiarch/Tuples
> +
> +  # can execute on 32bit chip
> +  mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;

I don't see the point of having a tuple that cannot be tested in any way. This sounds like deadcode to me. It should have at least a comment stating that it cannot be used yet.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Mon, 08 May 2023 18:50:02 +0000
Message-ID: <215158.rc1187778449@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1187778449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/vms.nix b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
> @@ -0,0 +1,56 @@
> [...]
> +        CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
> +        LIBS="-lrt"
> +      )'';
> +      configureFlags = [
> +        "--with-vmversion=5.0"
> +        "--with-src=src/spur64.cog"
> +        "--without-npsqueak"
> +        "--with-scriptname=spur64"

I find this confusing, better to use `--with-scriptname=squeak` rather than `spur64`.

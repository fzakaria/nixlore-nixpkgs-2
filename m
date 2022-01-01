From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Sat, 01 Jan 2022 08:13:53 +0000
Message-ID: <150491.rc777091809@nixpkgs.nixlore.dev>
In-Reply-To: <150491.rc767351535@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev> <150491.rc767351535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#discussion_r777091809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -438,7 +440,12 @@ stdenv.mkDerivation {
>      "-Dsmack=true"
>      "-Db_pie=true"
>      "-Dinstall-sysconfdir=false"
> -    "-Defi-ld=${stdenv.cc.bintools.targetPrefix}ld"
> +    "-Defi-ld=gold"

Since those values are directly passed to binutils, they should not break when cross compiling: https://github.com/systemd/systemd/pull/21264/files#diff-ba74c03f6f96be2712bae81ef72761cea2ec521483d82e64e1eb174809eb84a2R259

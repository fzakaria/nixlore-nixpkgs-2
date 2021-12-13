From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Mon, 13 Dec 2021 00:19:46 +0000
Message-ID: <150491.rc767351535@nixpkgs.nixlore.dev>
In-Reply-To: <150491.patch.dc3993531668@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev> <150491.patch.dc3993531668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#discussion_r767351535
X-GitHub-Login: andir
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

Note: systemd now only supports either `gold` or `bfd` as value here. We should test  cross compiling.

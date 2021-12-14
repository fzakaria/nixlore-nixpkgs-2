From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Tue, 14 Dec 2021 14:17:04 +0000
Message-ID: <150491.rc768708483@nixpkgs.nixlore.dev>
In-Reply-To: <150491.rc767351535@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev> <150491.rc767351535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#discussion_r768708483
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

This definitely breaks cross-compilation without any target prefix. We might need a wrapper when systemd does support a full name here.

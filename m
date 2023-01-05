From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 14:36:45 +0000
Message-ID: <209128.rc1062542679@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062413554@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062413554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062542679
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -80,13 +80,10 @@ in stdenv.mkDerivation rec {
>  
>    doCheck = false; # v2: no tests, v3: all tests get skipped in a sandbox
>  
> -  postFixup = "cd $out\n" + (if isFuse3 then ''
> -    install -D -m444 etc/fuse.conf $common/etc/fuse.conf
> -    install -D -m444 etc/udev/rules.d/99-fuse3.rules $common/etc/udev/rules.d/99-fuse.rules
> -  '' else ''

These `install`s are replaced by `-Dsysconfdir` in `mesonFlags`.

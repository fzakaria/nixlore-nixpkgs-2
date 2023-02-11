From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 14:42:47 +0000
Message-ID: <215551.rc1103639056@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101949048@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101949048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103639056
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Block based hash optimized for disk images";
> +    homepage = "https://gitlab.com/nirs/blkhash";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ noisersup ];
> +    platforms = platforms.linux;
> +  };

Yeah, wrapping binaries seems reasonable here. Fixed it, now qemu-utils are appended to the path for blksum, but not for whole derivation:
```
#! /nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash -e
export PATH='/nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0/bin'
exec -a "$0" "/nix/store/azwpks48b8wrdci8d2ajdrm7h5smx7xc-blkhash-0.6.1/bin/.blksum-wrapped"  "$@" 
```
> Note: after removing alipine-make-vm-image, qemu-utils is left installed - this looks
like a bug.

Please take a look at `nix-store --query --roots /nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0`, it should tell if path is used somewhere.

I've also added a simple way to disable `libnbd` in derivation, to make it possible to run it on other unix platforms. Let's wait for CI to check if it builds correctly!

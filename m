From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88x2bu: 2022-12-17 -> 2023-02-24
Date: Tue, 28 Feb 2023 02:40:16 +0000
Message-ID: <218536.rc1119517295@nixpkgs.nixlore.dev>
In-Reply-To: <218536.patch.2ce6d7392a8b@nixpkgs.nixlore.dev>
References: <218536@nixpkgs.nixlore.dev> <218536.patch.2ce6d7392a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218536#discussion_r1119517295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>  
>    preInstall = ''
>      mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +
> +    # Install 88x2bu.conf so it works in Linux 6.2 or newer.
> +    install -D -m 644 $src/88x2bu.conf $out/etc/modprobe.d/88x2bu.conf

I meant that is this file automatically added into `/etc/modprobe.d` (without adding it to `boot.extraModprobeConfig`.

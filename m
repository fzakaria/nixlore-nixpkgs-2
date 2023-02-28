From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88x2bu: 2022-12-17 -> 2023-02-24
Date: Tue, 28 Feb 2023 16:55:52 +0000
Message-ID: <218536.rc1120420470@nixpkgs.nixlore.dev>
In-Reply-To: <218536.rc1119517295@nixpkgs.nixlore.dev>
References: <218536@nixpkgs.nixlore.dev> <218536.rc1119517295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218536#discussion_r1120420470
X-GitHub-Login: otavio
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

I want to thank you for raising this. But, indeed, it doesn't work. I tried to find a way to blacklist it, but it doesn't seem to exist, except by using a NixOS module.

I've removed this install command, and the user must block the module by hand.

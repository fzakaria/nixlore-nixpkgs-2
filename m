From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Thu, 13 Jul 2023 10:30:45 +0000
Message-ID: <243242.rc1262362940@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1262362940
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -320,6 +305,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>            # Support for PKCS#11 in systemd-cryptsetup, systemd-cryptenroll and systemd-homed
>            { name = "libp11-kit.so.0"; pkg = opt (withHomed || withCryptsetup) p11-kit; }
> +
> +          # Password quality support
> +          { name = "libpasswdqc.so.1"; pkg = opt withPasswordQuality null; }

please @arianvp can you package passwdqc ? :P

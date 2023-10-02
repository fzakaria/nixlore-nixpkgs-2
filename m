From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Mon, 02 Oct 2023 13:18:51 +0000
Message-ID: <243242.rc1342684488@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1342637895@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1342637895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1342684488
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -146,17 +149,21 @@ assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withUkify -> withEfi;
> +assert withRepart -> withCryptsetup;
> +assert withBootloader -> withEfi;

Is `stdenv.hostPlatform.isEfi` true for PowerPC? If not, I think we should disable the bootloader for PowerPC.

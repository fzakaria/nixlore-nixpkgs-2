From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: skip EFI update to 252.1
Date: Thu, 29 Dec 2022 12:43:09 +0000
Message-ID: <208033.rc1058931606@nixpkgs.nixlore.dev>
In-Reply-To: <208033.patch.80665d606ab6@nixpkgs.nixlore.dev>
References: <208033@nixpkgs.nixlore.dev> <208033.patch.80665d606ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208033#discussion_r1058931606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -258,10 +259,13 @@ def main() -> None:
> [...]
> +        installed_version = version.parse(installed_match.group(1))
> +        available_version = version.parse(available_match.group(1))
> 
> -        if installed_version < available_version:
> +        # systemd 252 has a regression that leaves some machines unbootable, so we skip that update.
> +        # The fix is in 252.2
> +        # See https://github.com/systemd/systemd/issues/25363 and https://github.com/NixOS/nixpkgs/pull/201558#issuecomment-1348603263
> +        if installed_version < available_version and available_version > version.parse('252.1'):

It's also fine if systemd is a 251.

Setting `systemd.package` can be used to influence with version is available here, so we need to explicitly check for the bad versions. And probably log if we skip because we know its bad.

From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Fri, 20 May 2022 18:05:09 +0000
Message-ID: <172849.rc878414551@nixpkgs.nixlore.dev>
In-Reply-To: <172849.rc878217471@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.rc878217471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r878414551
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -244,26 +258,26 @@ def main() -> None:
> [...]
> +            raise Exception("could not determine systemd-boot version")
> +
> +        sdboot_version = sdboot_version_match.group(2)
> +        systemd_version = systemd_version_match.group(1)
> +
> +        if should_update(sdboot_version, systemd_version):
> +            print("updating systemd-boot from %s to %s" % (sdboot_version, systemd_version))
>              subprocess.check_call(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "update"])

I agree, I'll update the commit tomorrow.

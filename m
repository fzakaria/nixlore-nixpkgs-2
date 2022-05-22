From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Sun, 22 May 2022 08:51:05 +0000
Message-ID: <172849.rc878824952@nixpkgs.nixlore.dev>
In-Reply-To: <172849.rc878217471@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.rc878217471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r878824952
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

I added an `else` case to inform the user the script chose to not update `systemd-boot`. I struggled a bit to find a wording that includes both, the installed and available version which is not too awkward. I hope it's ok this way.

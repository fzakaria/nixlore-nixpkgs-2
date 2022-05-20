From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Fri, 20 May 2022 14:35:15 +0000
Message-ID: <172849.rc878217471@nixpkgs.nixlore.dev>
In-Reply-To: <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r878217471
X-GitHub-Login: jrobsonchase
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

Should probably print out some sort of "Not downgrading systemd-boot" message to let users know that their configuration isn't getting fully applied. Otherwise all seems reasonable to me :+1:

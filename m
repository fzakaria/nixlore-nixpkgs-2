From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: update bootloader if needed
Date: Tue, 08 Sep 2020 07:25:16 +0000
Message-ID: <90386.rc484705624@nixpkgs.nixlore.dev>
In-Reply-To: <90386.patch.42b92250b95a@nixpkgs.nixlore.dev>
References: <90386@nixpkgs.nixlore.dev> <90386.patch.42b92250b95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90386#discussion_r484705624
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -197,6 +197,22 @@ def main():
>              subprocess.check_call(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "install"])
>          else:
>              subprocess.check_call(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "--no-variables", "install"])
> +    else:
> +        # Update bootloader to latest if needed
> +        systemd_version = subprocess.check_output(["@systemd@/bin/bootctl", "--version"], universal_newlines=True).split()[1]
> +        sdboot_status = subprocess.check_output(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "status"], universal_newlines=True)

This line fails on my system, because of `Boot into FW: not supported`, which causes the entire command to fail, when then causes `check_output` to throw an exception. Is that the expected behavior in this case?

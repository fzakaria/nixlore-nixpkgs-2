From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Thu, 30 Sep 2021 15:16:15 +0000
Message-ID: <140046.rc719511501@nixpkgs.nixlore.dev>
In-Reply-To: <140046.rc719498970@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev> <140046.rc719498970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#discussion_r719511501
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -218,7 +218,7 @@ def main() -> None:
>          sdboot_status = subprocess.check_output(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "status"], universal_newlines=True)
>  
>          # See status_binaries() in systemd bootctl.c for code which generates this
> -        m = re.search("^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot (\d+)\)$",
> +        m = re.search("^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot ([0-9.]+)\)$",

@SuperSandro2000 That's not going to work - There can be multiple digits before the `.`, and I don't know that systemd's versioning scheme guarantees exactly one `.`. Seems reasonable to allow for more version levels, especially since they're just being compared with string ordering.

@pennae Good point, I had a similar one installed earlier today. I'll add the `[^)]*` :+1:

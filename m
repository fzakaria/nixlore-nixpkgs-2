From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Tue, 24 May 2022 10:26:17 +0000
Message-ID: <172849.rc880334625@nixpkgs.nixlore.dev>
In-Reply-To: <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r880334625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -244,27 +258,29 @@ def main() -> None:
> [...]
> -        sdboot_status = subprocess.check_output(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "status"], universal_newlines=True)
> +        systemd = subprocess.check_output(["@systemd@/bin/bootctl", "--version"], universal_newlines=True).split()[2]
> +        sdboot = subprocess.check_output(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "status"], universal_newlines=True)
>  
>          # See status_binaries() in systemd bootctl.c for code which generates this
> -        m = re.search("^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
> -                      sdboot_status, re.IGNORECASE | re.MULTILINE)
> +        sdboot_version_match = re.search("^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",

```suggestion
        sdboot_version_match = re.search(r"^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
```

or else escape sequences are unsupported.

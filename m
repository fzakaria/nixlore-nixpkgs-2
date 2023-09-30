From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Sat, 30 Sep 2023 17:39:00 +0000
Message-ID: <226692.rc1341990854@nixpkgs.nixlore.dev>
In-Reply-To: <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev> <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#discussion_r1341990854
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -324,17 +324,17 @@ def main() -> None:
> [...]
>      subprocess.check_call("@copyExtraFiles@")
>  
>      # Since fat32 provides little recovery facilities after a crash,
>      # it can leave the system in an unbootable state, when a crash/outage
>      # happens shortly after an update. To decrease the likelihood of this
>      # event sync the efi filesystem after each update.
> -    rc = libc.syncfs(os.open("@efiSysMountPoint@", os.O_RDONLY))
> +    rc = libc.syncfs(os.open("@entriesMountPoint@", os.O_RDONLY))

Needs a second syncfs command:
```
if "@xbootMountPoint@" != "@efiSysMountPoint@":
        rc = libc.syncfs(os.open("@efiSysMountPoint@", os.O_RDONLY))
        if rc != 0:
            print("could not sync @efiSysMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
```

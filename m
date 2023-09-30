From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Sat, 30 Sep 2023 17:41:03 +0000
Message-ID: <226692.rc1341991010@nixpkgs.nixlore.dev>
In-Reply-To: <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev> <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#discussion_r1341991010
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -286,8 +286,8 @@ def main() -> None:
>                  print("updating systemd-boot from %s to %s" % (installed_version, available_version))
>                  subprocess.check_call(["@systemd@/bin/bootctl", "--esp-path=@efiSysMountPoint@"] + bootctl_flags + ["update"])

Add an explicit `boot-path`?
```
if "@xbootMountPoint@" != "@efiSysMountPoint@":
        bootctl_flags.append("--boot-path=@xbootMountPoint@")
```

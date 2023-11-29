From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Wed, 29 Nov 2023 05:49:57 +0000
Message-ID: <260241.rc1408776685@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1408776685
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -242,6 +269,18 @@ in {
> [...]
>      assertions = [
> +      {
> +        assertion = (hasPrefix "/" efi.efiSysMountPoint);
> +        message = "The ESP mount point '${efi.efiSysMountPoint}' should be an absolute path";
> +      }
> +      {
> +        assertion = cfg.xbootldrMountPoint == null || (hasPrefix "/" cfg.xbootldrMountPoint);
> +        message = "The XBOOTLDR mount point '${cfg.xbootldrMountPoint}' should be an absolute path";

nitpick

```suggestion
        message = "The ESP mount point '${efi.efiSysMountPoint}' must be an absolute path";
      }
      {
        assertion = cfg.xbootldrMountPoint == null || (hasPrefix "/" cfg.xbootldrMountPoint);
        message = "The XBOOTLDR mount point '${cfg.xbootldrMountPoint}' must be an absolute path";
```

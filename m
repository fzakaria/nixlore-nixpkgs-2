From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 06:20:06 +0000
Message-ID: <92122.rc449744667@nixpkgs.nixlore.dev>
In-Reply-To: <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449744667
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -139,6 +159,8 @@ let
>  
>    # Generate a hard disk image containing a /boot partition and GRUB
>    # in the MBR.  Used when the `useBootLoader' option is set.
> +  # Uses `runInLinuxVM` to the image in a throwaway VM.

I think a verb is missing here:

```suggestion
  # Uses `runInLinuxVM` to create the image in a throwaway VM.
```

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Tue, 02 Nov 2021 17:37:50 +0000
Message-ID: <144013.rc741325439@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741325439
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,167 @@
> [...]
> +            url = "git://git.proxmox.com/git/pve-qemu.git";
> +            rev = "cc707c362ea5c8d832aac270d1ffa7ac66a8908f";
> +            sha256 = "00c6lpprv6l58lzikbg789kdr00dwjng2f4j94cind1d8cvgp5x6";
> +            fetchSubmodules = false;
> +          };
> +          in super.patches ++ [
> +            "${pve-qemu}/debian/patches/pve/0025-PVE-Backup-add-vma-backup-format-code.patch"
> +          ];

```suggestion
          patches = 
          let
            rev = "cc707c362ea5c8d832aac270d1ffa7ac66a8908f";
            path = "debian/patches/pve/0025-PVE-Backup-add-vma-backup-format-code.patch";
            vma-patch = pkgs.fetchpatch {
              url = "https://git.proxmox.com/?p=pve-qemu.git;a=blob_plain;hb=${rev};f=${path}";
              sha256 = "1z467xnmfmry3pjy7p34psd5xdil9x0apnbvfz8qbj0bf9fgc8zf";
            };
          in super.patches ++ [ vma-patch ];
```
This is much faster than fetching the whole repository with git.

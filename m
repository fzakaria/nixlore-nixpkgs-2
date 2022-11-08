From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: allow building UEFI images
Date: Tue, 08 Nov 2022 12:16:15 +0000
Message-ID: <182759.rc1016550444@nixpkgs.nixlore.dev>
In-Reply-To: <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
References: <182759@nixpkgs.nixlore.dev> <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182759#discussion_r1016550444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -191,6 +244,10 @@ with lib;
>        autoResize = true;
>        fsType = "ext4";
>      };
> +    fileSystems."/boot" = lib.mkIf (hasBootPartition) {

```suggestion
    fileSystems."/boot" = lib.mkIf hasBootPartition {
```

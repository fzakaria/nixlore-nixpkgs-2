From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: fix headless option
Date: Fri, 05 Nov 2021 01:03:11 +0000
Message-ID: <142408.rc743325360@nixpkgs.nixlore.dev>
In-Reply-To: <142408.patch.60369bb33353@nixpkgs.nixlore.dev>
References: <142408@nixpkgs.nixlore.dev> <142408.patch.60369bb33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142408#discussion_r743325360
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -38,7 +38,7 @@ in
>        };
>  
>      # Mount the vmblock for drag-and-drop and copy-and-paste.
> -    systemd.mounts = [
> +    systemd.mounts = mkIf (!cfg.headless) [

Why does this depend on headless or not? Can't the VM be run headless, but still use this shared folder?

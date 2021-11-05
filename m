From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: fix headless option
Date: Fri, 05 Nov 2021 11:00:46 +0000
Message-ID: <142408.rc743565115@nixpkgs.nixlore.dev>
In-Reply-To: <142408.rc743325360@nixpkgs.nixlore.dev>
References: <142408@nixpkgs.nixlore.dev> <142408.rc743325360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142408#discussion_r743565115
X-GitHub-Login: mschwaig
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

When I opened this PR Iooked on the web and that plus the comment above the mount lead me to believe that `vmware-vmblock-fuse` is required specifically for drag & drop. I did not find a lot of info indicating that it was required for shared folders as well.

The one thing that I found now that you're asking that points to `vmhgfs-fuse` needing `vmware-vmblock-fuse` to run as a service for shared folders to work is this section on the arch wiki:
https://wiki.archlinux.org/title/VMware/Install_Arch_Linux_as_a_guest#Systemd_2

The vmware docs [here](https://kb.vmware.com/s/article/60262) and [this](https://github.com/vmware/open-vm-tools/issues/321#issuecomment-460399660) make me think `vmhgfs-fuse` is what's actually required and `vmware-vmblock-fuse` is unrelated.

I did not do any testing with shared folders so far, since I did not think they would be affected.

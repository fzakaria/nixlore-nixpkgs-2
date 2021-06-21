From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 19:37:22 +0000
Message-ID: <127479.rc655653447@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654980859@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654980859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655653447
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +  };
> +  config = lib.mkIf (sshEnabled || serviceEnabled) {
> +    environment.systemPackages = [ pkgs.btrbk ] ++ cfg.extraPackages;
> +    security.sudo.extraRules = [
> +      {
> +        users = [ "btrbk" ];
> +        commands = [
> +          { command = "${pkgs.btrfs-progs}/bin/btrfs"; options = [ "NOPASSWD" ]; }

I took option 1 of the "dedicated btrbk user login" section of https://digint.ch/btrbk/doc/readme.html
Option 2 restricts possibilities differently but not that much more since all executables have the cap_sys_admin capability, which is nearly as powerful as root. Anyway btrfs send can read all files without respecting permissions, and btrfs receive can write anywhere and with any permissions/owners. These capabilities alone are enough to become root.

The "best" filtering is provided by ssh_filter_btrbk.sh actually.

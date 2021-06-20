From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Sun, 20 Jun 2021 19:50:49 +0000
Message-ID: <127479.rc654980883@nixpkgs.nixlore.dev>
In-Reply-To: <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r654980883
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +      {
> +        users = [ "btrbk" ];
> +        commands = [
> +          { command = "${pkgs.btrfs-progs}/bin/btrfs"; options = [ "NOPASSWD" ]; }
> +          { command = "${pkgs.coreutils}/bin/mkdir"; options = [ "NOPASSWD" ]; }
> +          { command = "${pkgs.coreutils}/bin/readlink"; options = [ "NOPASSWD" ]; }
> +          # for ssh, they are not the same than the one hard coded in ${pkgs.btrbk}
> +          { command = "/run/current-system/bin/btrfs"; options = [ "NOPASSWD" ]; }

(and same here)

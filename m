From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Sun, 09 Oct 2022 13:48:34 +0000
Message-ID: <193773.rc990791399@nixpkgs.nixlore.dev>
In-Reply-To: <193773.patch.23d5c9038e6c@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev> <193773.patch.23d5c9038e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#discussion_r990791399
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/nilfs2.nix b/nixos/modules/tasks/filesystems/nilfs2.nix
> @@ -0,0 +1,63 @@
> [...]
> +with lib;
> +
> +let
> +
> +  inInitrd = any (fs: fs == "nilfs2") config.boot.initrd.supportedFilesystems;
> +
> +  # this file is mandatory for nilfs_cleanerd - can be empty
> +  cleaner_conf = pkgs.writeText "nilfs_cleanerd.conf" ''

Would `(pkgs.formats.keyValue { }).generate "cleaner.conf" config.boot.nilfs2.cleanerd_conf` work here?

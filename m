From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: init erofs
Date: Fri, 12 May 2023 16:50:24 +0000
Message-ID: <231283.rc1192601434@nixpkgs.nixlore.dev>
In-Reply-To: <231283.patch.fa09e0a3c7cc@nixpkgs.nixlore.dev>
References: <231283@nixpkgs.nixlore.dev> <231283.patch.fa09e0a3c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231283#discussion_r1192601434
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/erofs.nix b/nixos/modules/tasks/filesystems/erofs.nix
> @@ -0,0 +1,21 @@
> [...]
> +in
> +
> +{
> +  config = lib.mkIf (inInitrd || inSystem) {
> +
> +    system.fsPackages = [ pkgs.erofs-utils ];
> +
> +    boot.initrd.kernelModules = lib.mkIf inInitrd [ "erofs" ];

Is `availableKernelModules` not enough here?

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pixelfed: Fix missing permissions for nginx serving files
Date: Tue, 06 Jun 2023 14:51:48 +0000
Message-ID: <236134.rc1219799354@nixpkgs.nixlore.dev>
In-Reply-To: <236134.rc1219707570@nixpkgs.nixlore.dev>
References: <236134@nixpkgs.nixlore.dev> <236134.rc1219707570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236134#discussion_r1219799354
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -391,6 +392,9 @@ in {
>          rsync -av --no-perms ${pixelfed}/storage-static/ ${cfg.dataDir}/storage
>          chmod -R +w ${cfg.dataDir}/storage
>  
> +        chmod g+x ${cfg.dataDir}/storage ${cfg.dataDir}/storage/app
> +        chmod -R g+rX ${cfg.dataDir}/storage/app/public

The most important thing here is correctness anyway and it seems more fragile to do the chmod/chown dance ourselves to ensure they are there rather than letting systemd doing the work, which can be as slow as doing it ourselves but maybe faster?

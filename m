From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Fix tests, fix broken webdav url
Date: Mon, 31 Jul 2023 11:41:59 +0000
Message-ID: <245357.rc1279175792@nixpkgs.nixlore.dev>
In-Reply-To: <245357.rc1278283762@nixpkgs.nixlore.dev>
References: <245357@nixpkgs.nixlore.dev> <245357.rc1278283762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245357#discussion_r1279175792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -14,12 +14,12 @@ in {
>      client = { ... }: {
>        services.davfs2.enable = true;
>        system.activationScripts.davfs2-secrets = ''
> -        echo "http://nextcloud/remote.php/webdav/ ${adminuser} ${adminpass}" > /tmp/davfs2-secrets
> +        echo "http://nextcloud/remote.php/dav/files/${adminuser} ${adminuser} ${adminpass}" > /tmp/davfs2-secrets

I think other people described this issue in https://github.com/rclone/rclone/issues/7103

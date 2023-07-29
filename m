From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Fix tests, fix broken webdav url
Date: Sat, 29 Jul 2023 10:40:45 +0000
Message-ID: <245357.rc1278283762@nixpkgs.nixlore.dev>
In-Reply-To: <245357.patch.b0ba7d2406ef@nixpkgs.nixlore.dev>
References: <245357@nixpkgs.nixlore.dev> <245357.patch.b0ba7d2406ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245357#discussion_r1278283762
X-GitHub-Login: Ma27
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

I understand that this is apparently needed to fix the test. But please leave an explanation in the PR's op and the commit message on the details (i.e. what in rclone has changed that this became necessary)?

EDIT: sorry @winterqt I missed somehow that you brought this up already :sweat_smile: 
Anyways, what Winter says then %)

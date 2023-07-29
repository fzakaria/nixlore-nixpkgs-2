From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Fix tests, fix broken webdav url
Date: Sat, 29 Jul 2023 10:39:50 +0000
Message-ID: <245357.rc1278283664@nixpkgs.nixlore.dev>
In-Reply-To: <245357.patch.b0ba7d2406ef@nixpkgs.nixlore.dev>
References: <245357@nixpkgs.nixlore.dev> <245357.patch.b0ba7d2406ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245357#discussion_r1278283664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -1,6 +1,6 @@
>  args@{ nextcloudVersion ? 27, ... }:
>  (import ../make-test-python.nix ({ pkgs, ...}: let
> -  username = "custom_admin_username";
> +  adminuser = "root";

Was this perhaps part of your debugging that you accidentally pushed? Apparently the issue was that we need a different URL now for rclone.
Also, I think that this is somewhat useful, i.e. to have the case tested with a non-standard admin user.

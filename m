From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 03:09:02 +0000
Message-ID: <216737.rc1109247859@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1109247859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/paths.patch b/pkgs/desktops/budgie/budgie-control-center/paths.patch
> @@ -0,0 +1,198 @@
> [...]
> +--- a/panels/user-accounts/user-utils.c
> ++++ b/panels/user-accounts/user-utils.c
> +@@ -497,7 +497,7 @@ is_valid_username_async (const gchar *username,
> +          * future, so it would be nice to have some official way for this
> +          * instead of relying on the current "--login" implementation.
> +          */
> +-        argv[0] = "/usr/sbin/usermod";
> ++        argv[0] = "@shadow@/bin/usermod";

When making this patch I looked up every reference to `/usr` and found this. This isn't in GNOME Control Center's `paths.patch`, I'm not sure if that's on purpose?

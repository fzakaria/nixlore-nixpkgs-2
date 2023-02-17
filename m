From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 03:45:57 +0000
Message-ID: <216737.rc1109271273@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1109247859@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1109247859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1109271273
X-GitHub-Login: bobby285271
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

This is previously patched in https://github.com/NixOS/nixpkgs/commit/1de94d59af634516ce1085f6e99f2a33b086e22f but it's later dropped in https://github.com/NixOS/nixpkgs/commit/fcf2213f74557a1a6c6d3ce677caefae9b7f5cfa, not sure the reason. Is adding users in `*-control-center` actually works with e.g. `users.mutableUsers` enabled (since I think only [`cc-add-user-dialog`](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/43.4.1/panels/user-accounts/cc-add-user-dialog.c#L353) uses it)?

(Ha! Saw @jtojnar in [gnome-control-center!653](https://gitlab.gnome.org/GNOME/gnome-control-center/-/merge_requests/653#note_678656))

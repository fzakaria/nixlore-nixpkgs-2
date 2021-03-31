From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 31 Mar 2021 19:38:44 +0000
Message-ID: <116544.rc605169814@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.91fad635f070@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.91fad635f070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r605169814
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/load-configuration-from-etc.patch b/pkgs/applications/window-managers/sway/load-configuration-from-etc.patch
> @@ -25,18 +29,20 @@ index 02b5d606..c03a9c0f 100644
> [...]
> -+		NIX_SYSCONFDIR "/sway/config",
> +@@ -374,7 +374,8 @@ static char *get_config_path(void) {
> + 		{ .prefix = home, .config_folder = ".i3"},
> + 		{ .prefix = config_home, .config_folder = "i3"},
> + 		{ .prefix = SYSCONFDIR, .config_folder = "sway"},
> +-		{ .prefix = SYSCONFDIR, .config_folder = "i3"}
> ++		{ .prefix = SYSCONFDIR, .config_folder = "i3"},
> ++		{ .prefix = NIX_SYSCONFDIR, .config_folder = "/sway/config"},

```suggestion
+		{ .prefix = NIX_SYSCONFDIR, .config_folder = "sway"},
```

Didn't test this (yet) but this diff suggests it and https://github.com/swaywm/sway/commit/8f5c546fcadbacae5f9828bc1bfac247186cfdfc confirms it (the new `config_path` function).

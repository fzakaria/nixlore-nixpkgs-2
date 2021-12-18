From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: add support for plugins
Date: Sat, 18 Dec 2021 04:59:50 +0000
Message-ID: <151155.rc771783534@nixpkgs.nixlore.dev>
In-Reply-To: <151155.rc771782901@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev> <151155.rc771782901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155#discussion_r771783534
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/rime-plugin-dir.patch b/pkgs/development/libraries/librime/rime-plugin-dir.patch
> @@ -0,0 +1,34 @@
> [...]
> + static void rime_plugins_initialize() {
> +-  rime::PluginManager::instance().LoadPlugins(RIME_PLUGINS_DIR);
> ++  char *plugin_dir_env = getenv("RIME_PLUGINS_DIR");
> ++  char plugins_dir[256];
> ++  if (plugin_dir_env == NULL) {
> ++    snprintf(plugins_dir, sizeof(plugins_dir),
> ++        "%s/%s/%s",
> ++        "/etc/profiles/per-user", getlogin(), RIME_PLUGINS_DIR

[nixos module of user groups](https://github.com/NixOS/nixpkgs/blob/eeef6e1341273588ba724819be35e937b7c66165/nixos/modules/config/users-groups.nix#L582-L595)

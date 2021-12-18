From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: add support for plugins
Date: Sat, 18 Dec 2021 04:51:38 +0000
Message-ID: <151155.rc771782901@nixpkgs.nixlore.dev>
In-Reply-To: <151155.patch.0620deceb032@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev> <151155.patch.0620deceb032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155#discussion_r771782901
X-GitHub-Login: pmeiyu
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

What is **/etc/profiles/per-user**? It does not exist on my NixOS system.

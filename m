From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: fix default plugin search paths
Date: Mon, 19 Jun 2023 14:32:04 +0000
Message-ID: <238268.rc1234146560@nixpkgs.nixlore.dev>
In-Reply-To: <238268.rc1233276883@nixpkgs.nixlore.dev>
References: <238268@nixpkgs.nixlore.dev> <238268.rc1233276883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238268#discussion_r1234146560
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default-plugin-search-paths.patch b/pkgs/applications/audio/ardour/default-plugin-search-paths.patch
> @@ -0,0 +1,55 @@
> [...]
> ++++ b/libs/ardour/plugin_manager.cc
> +@@ -305,7 +305,8 @@ PluginManager::PluginManager ()
> + 	if (lxvst_path.length() == 0) {
> + 		lxvst_path = "/usr/local/lib64/lxvst:/usr/local/lib/lxvst:/usr/lib64/lxvst:/usr/lib/lxvst:"
> + 			"/usr/local/lib64/linux_vst:/usr/local/lib/linux_vst:/usr/lib64/linux_vst:/usr/lib/linux_vst:"
> +-			"/usr/lib/vst:/usr/local/lib/vst";
> ++			"/usr/lib/vst:/usr/local/lib/vst:"
> ++			"$HOME/.lxvst:$HOME/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst:/etc/profiles/per-user/$USER/lib/lxvst";

It sounds like you prefer not to extend the patch, and I don't have strong feelings about it, so let's keep it as is then.

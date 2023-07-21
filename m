From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 21 Jul 2023 13:30:27 +0000
Message-ID: <236041.rc1270679743@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1270679743
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
> @@ -1,39 +1,34 @@
> [...]
> -          --suffix PATH : ${escapeShellArg (makeBinPath plugins)} \
> -          --suffix WAYFIRE_PLUGIN_PATH : ${escapeShellArg (makePluginPath plugins)} \
> -          --suffix WAYFIRE_PLUGIN_XML_PATH : ${escapeShellArg (makePluginXMLPath plugins)}
> -  done
> -  find ${application} -mindepth 1 -maxdepth 1 -not -name bin \
> -      -exec ln -s '{}' $out ';'
> -''
> +  meta = wayfire.meta // {

Nice!

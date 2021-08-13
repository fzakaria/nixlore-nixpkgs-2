From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Luarocks pyupdater followup
Date: Fri, 13 Aug 2021 17:49:21 +0000
Message-ID: <133296.c898623536@nixpkgs.nixlore.dev>
In-Reply-To: <133296@nixpkgs.nixlore.dev>
References: <133296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133296#issuecomment-898623536
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty sure this broke `pkgs/misc/vim-plugins/update.py` for me
```
❯ GITHUB_API_TOKEN=~/gh ./update.py --add allendang/nvim-expand-expr@main
warning: unknown setting 'experimental-features'
847 plugins were checked
updated /home/figsoda/.nixpkgs/pkgs/misc/vim-plugins/generated.nix
committing to nixpkgs "vimPlugins: update"
848 plugins were checked
updated /home/figsoda/.nixpkgs/pkgs/misc/vim-plugins/generated.nix
Traceback (most recent call last):
  File "/home/figsoda/.nixpkgs/pkgs/misc/vim-plugins/./update.py", line 94, in <module>
    main()
  File "/home/figsoda/.nixpkgs/pkgs/misc/vim-plugins/./update.py", line 90, in main
    pluginupdate.update_plugins(editor, args)
  File "/home/figsoda/.nixpkgs/maintainers/scripts/pluginupdate.py", line 575, in update_plugins
    plugin = fetch_plugin_from_pluginline(plugin_line)
  File "/home/figsoda/.nixpkgs/maintainers/scripts/pluginupdate.py", line 350, in fetch_plugin_from_pluginline
    plugin, _ = prefetch_plugin(*parse_plugin_line(plugin_line))
TypeError: pluginupdate.prefetch_plugin() argument after * must be an iterable, not PluginDesc
```

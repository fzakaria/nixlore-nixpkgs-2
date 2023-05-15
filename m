From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request & discussion: xplr plugins
Date: Mon, 15 May 2023 12:37:50 +0000
Message-ID: <232036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232036
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> xplr is a terminal UI based file explorer that aims to increase our terminal productivity by being a flexible, interactive orchestrator for the ever growing awesome command-line utilities that work with the file-system.

**xplr** provides a really extensive [plugin system](https://xplr.dev/en/plugin), alongside a [rich list of plugins](https://xplr.dev/en/awesome-plugins). I would like those plugins to be packaged in nixpkgs, in a category similar to `vimPlugins` so that everyone can access those plugins easily. 

The problem, however, is how xplr loads plugins. Adding those to your environment.packages ~~could~~ would be obsolete, as you have to  specify a path for each plugin, similar to this:
```lua
-- ${plugin-name} refers to a Github fetcher
package.path =
"${wl-clipboard-plugin}/init.lua;" ..
"${nuke-plugin}/init.lua;" ..
package.path
```

On traditional Linux distributions, this is not a problem. xplr expects you to put all plugins inside a `~/.config/xplr/plugins` directory by cloning them there. This is obviously an anti-pattern in Nix and we would like to avoid it. I, currently, receive the `init.lua` from each plugin's path in the store, but there could be a better solution that I am missing.

I am fully willing to work on packaging each and every xplr plugin if this is something we are easily able to add. I only would like to request a Nix expert's help in coordinating how the packages should be implemented. If the plugins were to be packaged right now, it would look something like

```lua
package.path =
"${pkgs.plugin-name}/init.lua;" ..
package.path
```

Unless we implement a module that receives the list of plugins and maps each plugin to resemble the plugin loading pattern.



**Metadata**

* homepage URL: https://xplr.dev/en/awesome-plugins.html
* source URL: https://xplr.dev/en/awesome-plugins.html
* platforms: any

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232036

From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request & discussion: xplr plugins
Date: Sat, 08 Jul 2023 11:30:45 +0000
Message-ID: <232036.c1627148805@nixpkgs.nixlore.dev>
In-Reply-To: <232036@nixpkgs.nixlore.dev>
References: <232036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232036#issuecomment-1627148805
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If all plugins are simply lua files, I think a simple `fetch -> unpack -> place in appropriate dirs` approach is fine.

> Unless we implement a module that receives the list of plugins and maps each plugin to resemble the plugin loading pattern.

That shouldn't be too hard. We could take a list of plugins, like
```nix
programs.xplr.plugins = with pkgs.xplrPlugins; [
  wl-clipboard
  nuke
  # ...
];
```

and in the module `config` we could map those plugins into the config file like this:
```nix
configFile = (concatStringsSep "\n" (map (e: ''package.path="${e}/init.lua;"'') cfg.plugins)) + cfg.extraConfig;
```

Of course, this could be expanded upon as needed.

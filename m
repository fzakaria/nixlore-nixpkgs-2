From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains IDE plugin codestream does not load properly
Date: Wed, 27 Jan 2021 22:16:45 +0000
Message-ID: <110342.c768615041@nixpkgs.nixlore.dev>
In-Reply-To: <110342@nixpkgs.nixlore.dev>
References: <110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110342#issuecomment-768615041
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a bad workaround to try the plugin :see_no_evil: 
```
nix-shell -p steam-run --run 'steam-run rider'
```

Found some notes on plugins:
They get unzipped to `~/.local/share/JetBrains/Rider2020.3`. this is the [default plugin directory](https://www.jetbrains.com/help/rider/Tuning_the_IDE.html#plugins-directory)
and can be overriden by setting `idea.plugins.path` in the `idea.properties` file.
The path to that file can be set by `RIDER_PROPERTIES` environment variable.

This mechanism also [works for other jetbrains IDEs](https://intellij-support.jetbrains.com/hc/en-us/articles/207240985-Changing-IDE-default-directories-used-for-config-plugins-and-caches-storage)
With this, I think it should be possible to make something like [`vscode-with-extensions`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/with-extensions.nix)
unless plugins need write access

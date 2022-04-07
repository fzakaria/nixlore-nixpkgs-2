From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brmodelo: init at 3.31
Date: Thu, 07 Apr 2022 14:10:42 +0000
Message-ID: <161706.rc845185060@nixpkgs.nixlore.dev>
In-Reply-To: <161706.rc845019780@nixpkgs.nixlore.dev>
References: <161706@nixpkgs.nixlore.dev> <161706.rc845019780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161706#discussion_r845185060
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/brmodelo/default.nix b/pkgs/applications/science/engineering/brmodelo/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    (makeDesktopItem {
> +      name = "brmodelo";
> +      desktopName = "brModelo";
> +      genericName = "Entity-relationship diagramming tool";
> +      exec = "brmodelo";
> +      icon = "brmodelo";
> +      comment = meta.description;
> +      categories = "Development;Education;Database;2DGraphics;ComputerScience;DataVisualization;Engineering;Java;";

@SuperSandro2000 odd, i didn't get that error. Turning that into a nix list, I get

```
brmodelo.desktop> Running desktop-file validation
brmodelo.desktop> /nix/store/sanlh1q3smh3m97rmk2bjfn5fkjwgvqa-brmodelo.desktop/share/applications/brmodelo.desktop: error: value "Development Education Database 2DGraphics ComputerScience DataVisualization Engineering Java" for key "Categories" in group "Desktop Entry" contains an unregistered value "Development Education Database 2DGraphics ComputerScience DataVisualization Engineering Java"; values extending the format should start with "X-"
brmodelo.desktop> /nix/store/sanlh1q3smh3m97rmk2bjfn5fkjwgvqa-brmodelo.desktop/share/applications/brmodelo.desktop: hint: value "Development Education Database 2DGraphics ComputerScience DataVisualization Engineering Java" for key "Categories" in group "Desktop Entry" does not contain a registered main category; application might only show up in a "catch-all" section of the application menu
```

If you search `grep --recursive --files-with-matches makeDesktopItem nixpkgs/pkgs | xargs grep "categories ="`, you'll see that all derivations use the format `categories = "cat1;cat2;cat3"`

```
$ nix --version
nix (Nix) 2.6.0
```

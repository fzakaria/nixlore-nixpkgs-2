From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gprojector: init at 3.0.2
Date: Sat, 15 Jan 2022 18:42:19 +0000
Message-ID: <154932.rc785340922@nixpkgs.nixlore.dev>
In-Reply-To: <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev> <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932#discussion_r785340922
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  desktopItem = makeDesktopItem {
> +    name = "gprojector";
> +    exec = "gprojector";
> +    desktopName = "G.Projector";
> +    comment = meta.description;
> +    categories = "Science;";
> +    extraEntries = "StartupWMClass = gov-nasa-giss-projector-GProjector";
> +  };

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "gprojector";
      exec = "gprojector";
      desktopName = "G.Projector";
      comment = meta.description;
      categories = "Science;";
      extraEntries = "StartupWMClass = gov-nasa-giss-projector-GProjector";
    })
  ];
```

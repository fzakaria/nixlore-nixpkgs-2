From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: init at 1.51c
Date: Thu, 22 Oct 2020 10:26:51 +0000
Message-ID: <100485.rc510051767@nixpkgs.nixlore.dev>
In-Reply-To: <100485.patch.49003ddddce5@nixpkgs.nixlore.dev>
References: <100485@nixpkgs.nixlore.dev> <100485.patch.49003ddddce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100485#discussion_r510051767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/iortcw/default.nix b/pkgs/games/iortcw/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pathsToLink = [ "/opt" ];
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  # so we can launch sp from mp game and vice versa
> +  postBuild = ''
> +    for i in `find -L $out/opt/iortcw -maxdepth 1 -type f -executable`
> +    do

```suggestion
    for i in `find -L $out/opt/iortcw -maxdepth 1 -type f -executable`; do
```

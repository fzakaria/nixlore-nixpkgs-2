From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Fri, 30 Sep 2022 15:51:55 +0000
Message-ID: <191922.rc984731962@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r984731962
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    cd ./ui/node_modules/.bin
> +
> +    for x in ${uiNodeDependencies}/lib/node_modules/.bin/*; do
> +      ln -sfv ./$(readlink "$x") ./$(basename "$x")
> +    done
> +
> +    cd ../../..

If you want to make this a little cleaner, you could use `pushd` and `popd`

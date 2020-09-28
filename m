From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:24:57 +0000
Message-ID: <95831.rc496288985@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r496288985
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +  postInstall = ''
> +      mkdir $out/share
> +      cp -r ${desktopItem}/share/applications $out/share
> +      for ex in "$out/bin/"* "$out/bin/postback/"*; do
> +         if [ ! -d "$ex" ]; then
> +           wrapProgram "$ex"
> +         fi
> +      done

I don't think this does anything, as the qt `mkDerivation` will wrap the programs for you

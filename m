From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alps: fix handling of themes and plugins
Date: Fri, 08 Jul 2022 12:49:10 +0000
Message-ID: <180699.rc916784353@nixpkgs.nixlore.dev>
In-Reply-To: <180699.patch.350faa448412@nixpkgs.nixlore.dev>
References: <180699@nixpkgs.nixlore.dev> <180699.patch.350faa448412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180699#discussion_r916784353
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -13,6 +13,20 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-cpY+lYM/nAX3nUaFknrRAavxDk8UDzJkoqFjJ1/KWeg=";
>  
> +  ldflags = [
> +    "-X main.themesPath=${placeholder "out"}/share/alps/themes"
> +    "-X git.sr.ht/~migadu/alps.PluginDir=${placeholder "out"}/share/alps/plugins"

Should this be main.PluginDir?

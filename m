From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 18 Sep 2022 11:34:31 +0000
Message-ID: <189091.rc973705942@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc969651664@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc969651664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r973705942
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ln -sv "${nodeModules}/node_modules" node_modules
> +    yarn --offline build
> +    patch -d dist -p1 < ${girpathsPatch}

I added a comment.

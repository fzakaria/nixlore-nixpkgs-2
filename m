From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Tue, 13 Sep 2022 13:55:33 +0000
Message-ID: <189091.rc969663166@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc969651664@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc969651664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r969663166
X-GitHub-Login: jtojnar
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

Why not patch the source file, then? **Edit:** never mind, it would require an extra dependency.

Maybe add a comment to explain this.

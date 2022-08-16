From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] o: init at 2.55.1
Date: Tue, 16 Aug 2022 07:34:31 +0000
Message-ID: <184506.rc946431274@nixpkgs.nixlore.dev>
In-Reply-To: <184506.patch.c6f7c997927e@nixpkgs.nixlore.dev>
References: <184506@nixpkgs.nixlore.dev> <184506.patch.c6f7c997927e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184506#discussion_r946431274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/o/default.nix b/pkgs/applications/editors/o/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  preBuild = "cd v2";
> +
> +  postInstall = ''
> +    cd ..
> +    installManPage o.1
> +  '' + lib.optionalString withGui ''
> +    make install-gui PREFIX=$out
> +    wrapProgram $out/bin/ko --prefix PATH : $out/bin

Why do we do this? If o is run from PATH this is already in PATH.

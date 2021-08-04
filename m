From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maker-panel: init at 0.12.4
Date: Wed, 04 Aug 2021 20:50:10 +0000
Message-ID: <132699.rc682949926@nixpkgs.nixlore.dev>
In-Reply-To: <132699.patch.df6d1ee32ac2@nixpkgs.nixlore.dev>
References: <132699@nixpkgs.nixlore.dev> <132699.patch.df6d1ee32ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132699#discussion_r682949926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/maker-panel/default.nix b/pkgs/tools/misc/maker-panel/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  postBuild = ''
> +    go-md2man --in docs/spec-reference.md --out maker-panel.5
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man5
> +    install -Dm755 maker-panel.5 $out/share/man/man5/maker-panel.5

Please use installManPage

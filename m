From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sat, 12 Mar 2022 21:10:08 +0000
Message-ID: <161342.rc825351293@nixpkgs.nixlore.dev>
In-Reply-To: <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825351293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +let
> +  pythonDeps = [
> +    python.pkgs.certifi
> +    python.pkgs.paramiko
> +  ];
> +  site = ''
> +
> +    import sys; sys.path.extend([${concatStringsSep ", " (map (x: ''"${x}/${python.sitePackages}"'') pythonDeps)}])

Why are we not using the standard python tooling?

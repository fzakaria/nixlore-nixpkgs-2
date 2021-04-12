From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Mon, 12 Apr 2021 14:48:34 +0000
Message-ID: <107424.rc611697347@nixpkgs.nixlore.dev>
In-Reply-To: <107424.rc558841680@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev> <107424.rc558841680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#discussion_r611697347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-ls/default.nix b/pkgs/development/tools/jdt-ls/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    let
> +      # There are config_ss_* directories too, use them to run the lightweight
> +      # version, see
> +      # https://github.com/eclipse/eclipse.jdt.ls/wiki/Running-the-lightweight-syntax-language-server
> +      config-path = if stdenv.isDarwin then "config_mac" else "config_linux";
> +    in
> +    ''
> +      JARs_dir=$out/share/plugins

``share/java/plugins`` would be a better idea because it is java specific and it is clear in a combined environment where the path is coming from.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Thu, 09 Jul 2020 22:08:47 +0000
Message-ID: <92786.rc452517541@nixpkgs.nixlore.dev>
In-Reply-To: <92786.rc452178537@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev> <92786.rc452178537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#discussion_r452517541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -38,6 +40,25 @@ buildPythonApplication rec {
> [...]
> +  # certbot.withPlugins has a similar calling convention as python*.withPackages
> +  # it gets invoked with a lambda, and invokes that lambda with the python package set matching certbot's:
> +  # certbot.withPlugins (cp: [ cp.certbot-dns-foo ])
> +  passthru.withPlugins = f: let
> +    # call the lambda with python.pkgs, get back a list of plugins
> +    plugins = (f python.pkgs);
> +    # combine all required python modules
> +    runtimeClosure = lib.flatten (map (p: [p] ++ p.passthru.requiredPythonModules) plugins);

certbot plugins are python modules, so this is probably obsoleted.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Thu, 09 Jul 2020 18:48:12 +0000
Message-ID: <92786.rc452420743@nixpkgs.nixlore.dev>
In-Reply-To: <92786.rc452178112@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev> <92786.rc452178112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#discussion_r452420743
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -38,6 +40,25 @@ buildPythonApplication rec {
>  
>    checkInputs = [ pytest_xdist pytest dateutil ];
>  
> +  # certbot.withPlugins has a similar calling convention as python*.withPackages
> +  # it gets invoked with a lambda, and invokes that lambda with the python package set matching certbot's:
> +  # certbot.withPlugins (cp: [ cp.certbot-dns-foo ])
> +  passthru.withPlugins = f: let

But `python.withPackages` also provides a `$out/bin/python`, so one would need to symlink /only/ the entrypoint, leading to two "intermediate" derivations, right?

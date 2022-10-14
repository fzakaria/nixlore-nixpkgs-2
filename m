From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certbot: 1.29.0 -> 1.31.0
Date: Fri, 14 Oct 2022 20:39:31 +0000
Message-ID: <195646.rc996130518@nixpkgs.nixlore.dev>
In-Reply-To: <195646.patch.a85578e40171@nixpkgs.nixlore.dev>
References: <195646@nixpkgs.nixlore.dev> <195646.patch.a85578e40171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195646#discussion_r996130518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -59,15 +76,17 @@ buildPythonPackage rec {
> [...]
> -  } ''
> -    mkdir -p $out/bin
> -    cd $out/bin
> -    ln -s ${pythonEnv}/bin/certbot
> -  '';
> +    in
> +    runCommand "certbot-with-plugins"
> +      { } ''

This is ugly but correct...

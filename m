From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Mon, 20 Jun 2022 13:24:25 +0000
Message-ID: <147378.rc901659016@nixpkgs.nixlore.dev>
In-Reply-To: <147378.rc759561532@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev> <147378.rc759561532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r901659016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi
> +, isPy3k
> +, ruamel-yaml
> +}:
> +let
> +  pinned-ruamel-yaml = ruamel-yaml.overridePythonAttrs (

> `overridePythonAttrs` is already used for 6 packages inside python-modules.

Thats really bad and not allowed in pythonPackages and should be immediately removed.
Since this is a cli it should be moved outside of pythonPackages where overridePythonAttrs is allowed.

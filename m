From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 19:07:37 +0000
Message-ID: <156188.rc790175153@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790173894@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790173894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790175153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
> @@ -34,4 +35,14 @@ buildPythonPackage rec {
> [...]
> +    src = fetchPypi {
> +      inherit (old) pname;
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +    propagatedBuildInputs = [ markupsafe ];
> +  });

This is is forbidden. We cannot use it as a stop gap. It causes massive issues when the two versions end up in a single python env. We can also revert the update of wtforms and override it for the one package that actually needs it.

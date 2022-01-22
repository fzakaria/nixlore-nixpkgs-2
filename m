From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 18:53:04 +0000
Message-ID: <156188.rc790173894@nixpkgs.nixlore.dev>
In-Reply-To: <156188.r860232322@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.r860232322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790173894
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

This is not how we do such things in pythonPackages. I assume the packages share the module name which means we can't do it like this and need to overwrite it for every end application that we want to fix. This is due to limitations in python which we did not come around yet.

Also if we would add another version it would be in top-level named wtforms_2.

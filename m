From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 18:57:05 +0000
Message-ID: <156188.rc790174255@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790173894@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790173894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790174255
X-GitHub-Login: arcnmx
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

feel free to suggest an alternative, but I'd rather revert https://github.com/NixOS/nixpkgs/pull/155221 and override it for the single package that needs 3.0 (which hasn't even been merged yet?) rather than copy-paste this into like 10 different packages :(

I agree that this isn't great, but it's meant as a stop-gap to be removed once the rest of the ecosystem has been updated. Copying it all would hurt me too much to submit, though feel free to amend this PR accordingly (I think that's how that github checkbox works?)

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.speechbrain: 0.5.14 -> 0.5.15
Date: Wed, 09 Aug 2023 09:53:42 +0000
Message-ID: <248109.rc1288240720@nixpkgs.nixlore.dev>
In-Reply-To: <248109.rc1288239106@nixpkgs.nixlore.dev>
References: <248109@nixpkgs.nixlore.dev> <248109.rc1288239106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248109#discussion_r1288240720
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -20,7 +21,15 @@ buildPythonPackage rec {
> [...]
> +    (ruamel-yaml.overridePythonAttrs (old: rec {
> +        version = "0.17.28";
> +        src = fetchPypi {
> +          pname = "ruamel.yaml";
> +          inherit version;
> +          hash = "sha256-O/bfHEgdJGOmM75u6G6K7OlBuzKYqaDNbQhl9Hsd3OY=";
> +        };
> +    }))

Ok, I am observing this right now because `speechbrain` fails to build.
What do you suggest ? Wait for upstream `hyperpyyaml` to adapt to latest `ruamel-yaml` ?

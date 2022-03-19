From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns-admin: fix build
Date: Sat, 19 Mar 2022 11:39:23 +0000
Message-ID: <161896.rc830474392@nixpkgs.nixlore.dev>
In-Reply-To: <161896.rc815530474@nixpkgs.nixlore.dev>
References: <161896@nixpkgs.nixlore.dev> <161896.rc815530474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161896#discussion_r830474392
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
> @@ -1,8 +1,32 @@
> [...]
>    pytest-benchmark, isPy27, enum34 }:
>  
> +let
> +  jsonschema320 = jsonschema.overridePythonAttrs (oldAttrs: rec {
> +    version = "3.2.0";
> +
> +    src = fetchPypi {
> +      inherit (oldAttrs) pname;

It looks like bravado-core does not work with jsonschema 4, there’s an upstream PR to pin it to <4 because of bugs: https://github.com/Yelp/bravado-core/pull/385
As bravado-core is a library, I also don’t know a way to override it for all dependencies once, therefore the override of `swagger-spec-validator` to not end up with two different versions of jsonschema (which does not compile).

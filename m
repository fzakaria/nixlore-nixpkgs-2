From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 18 May 2023 21:54:09 +0000
Message-ID: <231252.rc1198341864@nixpkgs.nixlore.dev>
In-Reply-To: <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1198341864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/wrapper.nix b/pkgs/development/python-modules/qtile/wrapper.nix
> @@ -0,0 +1,9 @@
> [...]
> +(python3.withPackages (_: [ python3.pkgs.qtile ])).overrideAttrs (_: {
> +  # otherwise will be exported as "env", this restores `nix search` behavior
> +  name = "${python3.pkgs.qtile.pname}-${python3.pkgs.qtile.version}";
> +  # export underlying qtile package
> +  passthru = { unwrapped = python3.pkgs.qtile; };
> +  # restore original qtile attrs
> +  inherit (python3.pkgs.qtile) pname version meta;
> +})

```suggestion
{ python3 }:

(python3.withPackages (_: [ python3.pkgs.qtile ])).overrideAttrs (_: {
  # restore some qtile attrs, beautify name
  inherit (python3.pkgs.qtile) pname version meta;
  name = with python3.pkgs.qtile; "${pname}-${version}";

  passthru.unwrapped = python3.pkgs.qtile;
})
```

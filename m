From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ttp: use ttp-templates from modules
Date: Thu, 19 May 2022 08:34:46 +0000
Message-ID: <173579.rc876771942@nixpkgs.nixlore.dev>
In-Reply-To: <173579.patch.e1016a44b53f@nixpkgs.nixlore.dev>
References: <173579@nixpkgs.nixlore.dev> <173579.patch.e1016a44b53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173579#discussion_r876771942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
> @@ -22,24 +18,14 @@ buildPythonPackage rec {
> [...]
> -
> -  pytestFlagsArray = [
> -    # The other tests requires data which is no part of the source
> -    "test/test_ttp_templates_methods.py"
> -    "test/test_yang_openconfig_lldp.py"
> -  ];
> +  # Circular dependency on ttp
> +  doCheck = false;

This should be moved into passthru.checks instead of being disabled entirely.

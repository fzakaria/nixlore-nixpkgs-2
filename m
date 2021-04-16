From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 19:24:02 +0000
Message-ID: <119628.rc615075795@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615075795
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smhi/default.nix b/pkgs/development/python-modules/smhi/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, requests-toolbelt
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "smhi";
> +  version = "1.0.13";
> +
> +  src = fetchPypi {

The source tarball published on PyPI doesn't contains the tests but the source from GitHub does. It looks like that it will not be possible to run the tests as they want to communicate with `opendata-download-metfcst.smhi.se:443`.

If that's the case add `doCheck = false;` and remove all test related inputs.

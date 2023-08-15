From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.vega: 3.6.0 -> 4.0.0; python310Packages.altair: 5.0.1 -> unstable-2023-08-12
Date: Tue, 15 Aug 2023 10:04:26 +0000
Message-ID: <249106.rc1294413767@nixpkgs.nixlore.dev>
In-Reply-To: <249106.rc1294312994@nixpkgs.nixlore.dev>
References: <249106@nixpkgs.nixlore.dev> <249106.rc1294312994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249106#discussion_r1294413767
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anywidget/default.nix b/pkgs/development/python-modules/anywidget/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "anywidget";
> +  version = "0.6.3";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Good point.
We prefer to avoid `repo = pname` in `fetchFromGitHub` because they are not necessarily the same.
I mean, `repo` and `pname` are semantically different.
However, pname [should be the same](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing) for python packages as PyPI's pname.
The pname in buildPythonPackage and the pname in fetchPypi are essentially the same things.

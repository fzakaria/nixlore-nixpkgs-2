From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Mon, 16 Jan 2023 22:10:56 +0000
Message-ID: <205364.rc1071603720@nixpkgs.nixlore.dev>
In-Reply-To: <205364.patch.64c7c5df40f8@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.patch.64c7c5df40f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1071603720
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;

Python uses `installCheckPhase` and already defaults to `doInstallCheck = true`

The catppuccin repo uses `pytest`, but the PyPI distribution does not provide the tests so you can't even run them here and converting it to use `fetchFromGitHub` needs the `python3Packages.poetry-dynamic-versioning` derivation to work, which currently fails after that last staging-next bumped it

So it's probably best to just remove this line for now until that's working (I'm about to submit a PR for that now), and I can confirm that removing this line does not change the drv at all

```suggestion
```

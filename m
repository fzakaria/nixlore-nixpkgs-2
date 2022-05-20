From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-drawio-exporter: init at 0.8.0
Date: Fri, 20 May 2022 14:04:33 +0000
Message-ID: <173730.rc878183516@nixpkgs.nixlore.dev>
In-Reply-To: <173730.patch.3d162497370c@nixpkgs.nixlore.dev>
References: <173730@nixpkgs.nixlore.dev> <173730.patch.3d162497370c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173730#discussion_r878183516
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix b/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-b079XmbZIZvIiCInwv4S+lqOnLpzZVKZP69eYQWVahA=";
> +  };
> +
> +  propagatedBuildInputs = [ mkdocs ];

Reading the docs and source of this plugin i have seen that it's possible to define the drawio executable, but if you don't provide one they will search in the PATH environment: https://github.com/LukeCarrier/mkdocs-drawio-exporter/blob/master/mkdocsdrawioexporter/exporter.py#L192

In this case we can simply add `drawio-headless` to the propagated build inputs. This provides the user a working default config so they don't *have to* (but still *can* override via config) define a drawio executable path

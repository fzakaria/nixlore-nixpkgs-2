From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Thu, 29 Oct 2020 18:36:18 +0000
Message-ID: <102060.rc514482546@nixpkgs.nixlore.dev>
In-Reply-To: <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r514482546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  #
> +  #[tool.poetry.dev-dependencies]
> +  #pylint = "^2.4"
> +  #rope = "^0.14.0"
> +  #isort = "^4.3"
> +
> +  checkInputs = [ pytest ];
> +  nativeBuildInputs = [ black jinja2 inkscape imagemagick round ];

The `nativeBuildInputs` are only available during the build. That does not seem sensible for most of these.

- black is an optioniated reformatter for python code, we don't need that in packaging at all
- jinja2 is a templating library, needs to be `propagatedBuildInputs`
- inkscape, imagemagick and round … not sure, likely `buildInputs` or `propagatedBuildInputs` when that doesn't work

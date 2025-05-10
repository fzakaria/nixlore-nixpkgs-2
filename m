From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Sat, 10 May 2025 21:05:59 +0000
Message-ID: <257943.rc2083290465@nixpkgs.nixlore.dev>
In-Reply-To: <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2083290465
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
> @@ -0,0 +1,84 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
> +  '';
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  dependencies =
> +    [ beets ]

The Python ecosystem's `dependencies` attribute is pretty much the same as `propagatedBuildInputs`. This package needs `beets` for build, and should be added to a runtime closure of a `beets` derivation that the user wants to use. Hence, it should be in a `nativeBuildInputs` list.

For comparison:

- `beets-alternatives` puts `beets` in `nativeBuildInputs`
- `beets-copyartifacts` puts `beets` in `nativeCheckInputs`
- The `beets-audible` also uses the `dependencies` attribute, and I suspect this plugin also cannot be used as instructed [here](https://github.com/NixOS/nixpkgs/blob/e06e469c8e2d893f1f0dcb55bbd9de8904ee0cf5/pkgs/tools/audio/beets/default.nix#L17-L20).

Although I am a beets maintainer, I think I don't have the spoons to force consistency between all the plugins, but I think the first option is the most reasonable one.

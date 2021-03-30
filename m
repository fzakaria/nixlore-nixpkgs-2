From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pyre: remove"
Date: Tue, 30 Mar 2021 08:02:18 +0000
Message-ID: <118014.rc603870899@nixpkgs.nixlore.dev>
In-Reply-To: <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev> <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014#discussion_r603870899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  ];
> +  buildPhase = ''
> +    bash scripts/build-pypi-package.sh --version ${pyre-version} --bundle-typeshed ${typeshed}
> +    cp -r build/dist dist
> +  '';
> +  checkPhase = ''
> +    bash scripts/run-python-tests.sh
> +  '';

meta should be in the final package, too.

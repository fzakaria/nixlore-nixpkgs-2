From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{panel,bokeh}: update packages
Date: Thu, 08 Apr 2021 19:12:00 +0000
Message-ID: <118737.rc610018407@nixpkgs.nixlore.dev>
In-Reply-To: <118737.patch.5e2eccd2981f@nixpkgs.nixlore.dev>
References: <118737@nixpkgs.nixlore.dev> <118737.patch.5e2eccd2981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118737#discussion_r610018407
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -8,19 +8,39 @@
> [...]
> +  # Downside of disabling bundling is that in an airgapped environment
> +  # one may miss assets.
> +  # https://github.com/holoviz/panel/issues/1819
> +  preBuild = ''
> +    substituteInPlace setup.py --replace "bundle_resources()" ""
> +    pushd panel
> +    ln -s ${node.nodeDependencies}/lib/node_modules
> +    export PATH="${node.nodeDependencies}/bin:$PATH"

I think the export could have been removed actually

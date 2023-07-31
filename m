From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.cmsis-pack-manager: 0.4.0 -> 0.5.2; python3.pkgs.pyocd: 0.34.1 -> 0.34.3
Date: Mon, 31 Jul 2023 22:15:43 +0000
Message-ID: <216150.rc1279935276@nixpkgs.nixlore.dev>
In-Reply-To: <216150.patch.a69bc7a6ae6b@nixpkgs.nixlore.dev>
References: <216150@nixpkgs.nixlore.dev> <216150.patch.a69bc7a6ae6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216150#discussion_r1279935276
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -1,78 +1,58 @@
> [...]
> -  '';
> -
> -  nativeBuildInputs = [ setuptools-scm ];
> -  propagatedBuildInputs = [ appdirs milksnake pyyaml ];
>  
> -  nativeCheckInputs = [ hypothesis jinja2 mock pytestCheckHook ];
> +  nativeBuildInputs = [ rustPlatform.cargoSetupHook rustPlatform.maturinBuildHook ];
> +  propagatedNativeBuildInputs = [ cffi ];

Is there any particular reason `cffi` is added to `propagatedNativeBuildInputs` instead of `propagatedBuildInputs`?

It's something that's needed on the host platform and right now `nix run nixpkgs#pyocd` complains about missing cffi because this causes it to not be included in the wrapper

I don't use `pyocd`, but someone asked about it in Matrix and I happened to notice this and also noticed that moving this to `propagatedBuildInputs` fixes `nix run nixpkgs#pyocd`

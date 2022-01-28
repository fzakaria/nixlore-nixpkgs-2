From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-rpc: add patch for typing_extensions 4.0.2.0
Date: Fri, 28 Jan 2022 11:42:35 +0000
Message-ID: <157127.rc794433042@nixpkgs.nixlore.dev>
In-Reply-To: <157127.patch.012a4cbce8e1@nixpkgs.nixlore.dev>
References: <157127@nixpkgs.nixlore.dev> <157127.patch.012a4cbce8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157127#discussion_r794433042
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transmission-rpc/default.nix b/pkgs/development/python-modules/transmission-rpc/default.nix
> @@ -6,18 +6,35 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "sha256-Ys9trQMCHqxBSaTobWt8WZwi1F8HKTUKaIxvyo6ZPP0=";
>    };
>  
> +  # remove once upstream has tagged version with dumped typing-extensions
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'version = "3.10.0.2"' 'version = "4.0.1"' \

If we don't update the package version and just apply a patch there is no need to patch the version at all.

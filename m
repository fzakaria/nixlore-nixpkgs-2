From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linode-api: 4.1.8b1 -> 5.0.0
Date: Wed, 17 Feb 2021 20:20:18 +0000
Message-ID: <113511.rc577916849@nixpkgs.nixlore.dev>
In-Reply-To: <113511.patch.8903bbf6a82d@nixpkgs.nixlore.dev>
References: <113511@nixpkgs.nixlore.dev> <113511.patch.8903bbf6a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113511#discussion_r577916849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
> @@ -1,41 +1,42 @@
> [...]
> +    sha256 = "0lqi15vks4fxbki1l7n1bfzygjy3w17d9wchjxvp22ijmas44yai";
>    };
>  
> -  meta = {
> +  propagatedBuildInputs = [ requests ];
> +
> +  postPatch = ''
> +    sed -i -e '/"enum34",/d' setup.py

I would prefer using substituteInPlace because sed fails silently.

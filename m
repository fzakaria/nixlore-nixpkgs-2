From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydeck: 0.7.1 -> 0.8.0
Date: Sun, 06 Aug 2023 17:38:55 +0000
Message-ID: <247508.rc1285244856@nixpkgs.nixlore.dev>
In-Reply-To: <247508.patch.aed8dcf855e9@nixpkgs.nixlore.dev>
References: <247508@nixpkgs.nixlore.dev> <247508.patch.aed8dcf855e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247508#discussion_r1285244856
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,53 +1,59 @@
> [...]
> -
> -  nativeCheckInputs = [ pytestCheckHook pandas ];
> -
> -  # tries to start a jupyter server
> -  disabledTests = [ "test_nbconvert" ];
> +  nativeBuildInputs = [
> +    setuptools
> +  ];

Since you're here, would you mind also adding `wheel`? It's implicitly added by Python setup hooks at the moment, but I'm hoping that will change with some work I'm doing.

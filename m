From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Wed, 21 Jun 2023 19:08:53 +0000
Message-ID: <235798.rc1237519490@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1235976961@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1235976961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1237519490
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests tqdm wasabi plac platformdirs ];
> +
> +  nativeBuildInputs = [ cython mecab setuptools-scm ];
> +
> +  pythonImportsCheck = [ "unidic" ];
> +
> +  patches = [ ./download.patch ];

The library needs to download a dictionary from the internet at runtime. It tries to download the file where the library is located (in the nix store, which is read-only) and crashes. This patch changes the download directory to the user's home .cache folder. Though as @natsukium said we could also pick another destination folder.

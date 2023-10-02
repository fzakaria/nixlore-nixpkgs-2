From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataprep-ml: init at 0.0.18
Date: Mon, 02 Oct 2023 06:28:48 +0000
Message-ID: <257079.rc1342315589@nixpkgs.nixlore.dev>
In-Reply-To: <257079.patch.283ab0a6394e@nixpkgs.nixlore.dev>
References: <257079@nixpkgs.nixlore.dev> <257079.patch.283ab0a6394e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257079#discussion_r1342315589
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # PyPI tarball has no tests
> +  doCheck = false;
> +
> +  # Package import requires NLTK data to be downloaded
> +  # It is the only way to set NLTK_DATA environment variable,
> +  # so that it is available in pythonImportsCheck
> +  env.NLTK_DATA = testNltkData;

It's a bit tricky.
I feel like we need to do something about type-infer.

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mtcnn: init at 0.1.1
Date: Thu, 28 Dec 2023 06:00:09 +0000
Message-ID: <260878.rc1437407562@nixpkgs.nixlore.dev>
In-Reply-To: <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
References: <260878@nixpkgs.nixlore.dev> <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260878#discussion_r1437407562
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    opencv3
> +    keras
> +    tensorflow
> +  ];
> +

Could you please enable tests with `pytestCheckHook` and `pythonImportsCheck`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages

My concern is that this package has not been maintained in over two years.
As you know, machine learning packages change too fast, and if we can't confirm that it works, it will be scrapped as soon as it is merged.

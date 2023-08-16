From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 15:42:47 +0000
Message-ID: <249297.rc1296106116@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294788860@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294788860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1296106116
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "d792b312c18870bad8c16f7cbac3e48dd4683abc";
> +    sha256 = "mJo7++JF/NEPI4/g/+8+UpXAR/pPgmr2Mlaaj79kRNQ=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace 'opencv-python>=4.5' ""
> +  '';

Would you please use `pytestCheckHook`?
`python setup.py test` is deprecated and it seems to cause this problem.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mtcnn: init at 0.1.1
Date: Thu, 28 Dec 2023 05:49:47 +0000
Message-ID: <260878.rc1437403983@nixpkgs.nixlore.dev>
In-Reply-To: <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
References: <260878@nixpkgs.nixlore.dev> <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260878#discussion_r1437403983
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256:0arhh6ir8vrmscgg0i9yi6qz6g7fz10r022a7nw2rrjbb1s755fh";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "opencv-python>=4.1.0" ""
> +  '';

Can we use `pythonRelaxDepsHook` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook

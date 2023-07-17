From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Mon, 17 Jul 2023 04:47:57 +0000
Message-ID: <243873.rc1264840548@nixpkgs.nixlore.dev>
In-Reply-To: <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1264840548
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -79,14 +83,27 @@ buildPythonPackage {
> [...]
> +    torchvision
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace setup.py --replace "black==" "black>="
> +    cd tests
> +  '';
> +

```suggestion
```
I tried to add some changes to make the test work, but I could not run it because it would try to download data or hang.
I don't think these are necessary, as they are incomplete anyway.

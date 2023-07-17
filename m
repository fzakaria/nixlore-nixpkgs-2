From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Mon, 17 Jul 2023 15:03:56 +0000
Message-ID: <243873.rc1265505820@nixpkgs.nixlore.dev>
In-Reply-To: <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1265505820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -79,14 +83,27 @@ buildPythonPackage {
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    black
> +    torchvision
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace setup.py --replace "black==" "black>="

If they really pin black, we should unpin it but in postPatch

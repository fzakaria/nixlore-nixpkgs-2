From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 23 Apr 2022 03:15:27 +0000
Message-ID: <165715.rc856835748@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r856835748
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    numpy
> +    scipy
> +    scikitimage
> +    pyyaml
> +    qudida
> +  ];
> +
> +  checkInputs = [ pytest pytorch torchvision imgaug opencv3 ];

Normally I would suggest switching to `pytestCheckHook` as mentioned below, which would also allow removing optional dependencies since the test runner skips the relevant tests automatically, but it seems to hang on this test suite for some reason.

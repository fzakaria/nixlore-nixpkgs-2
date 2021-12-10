From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: make the test-driver a python package
Date: Fri, 10 Dec 2021 12:26:43 +0000
Message-ID: <149329.rc766638684@nixpkgs.nixlore.dev>
In-Reply-To: <149329.rc766611665@nixpkgs.nixlore.dev>
References: <149329@nixpkgs.nixlore.dev> <149329.rc766611665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149329#discussion_r766638684
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, socat
> +, tesseract4
> +, vde2
> +}:
> +
> +let
> +  ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
> +  imagemagick_tiff = imagemagick_light.override { inherit libtiff; };

moved the overrides to the callPackage site

From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: make the test-driver a python package
Date: Fri, 10 Dec 2021 11:39:12 +0000
Message-ID: <149329.rc766611665@nixpkgs.nixlore.dev>
In-Reply-To: <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
References: <149329@nixpkgs.nixlore.dev> <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149329#discussion_r766611665
X-GitHub-Login: lovesegfault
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

I would move these overrides to the `callPackage` site.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Wed, 19 May 2021 09:04:20 +0000
Message-ID: <109407.rc635051125@nixpkgs.nixlore.dev>
In-Reply-To: <109407.patch.e4d7bae74c54@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev> <109407.patch.e4d7bae74c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#discussion_r635051125
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -61,7 +61,7 @@ in buildPythonPackage {
>      platform = if stdenv.isDarwin then "mac" else "linux";
>      unit = if cudaSupport then "gpu" else "cpu";
>      key = "${platform}_py_${pyVerNoDot}_${unit}";
> -  in fetchurl packages.${key};
> +  in fetchurl packages.${key} or { };

is it relevant ?

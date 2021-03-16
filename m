From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Tue, 16 Mar 2021 03:16:54 +0000
Message-ID: <116496.rc594832565@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r594832565
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/bin.nix b/pkgs/development/python-modules/tensorflow/2/bin.nix
> @@ -96,10 +96,17 @@ in buildPythonPackage {
> [...]
> +    # Tensorflow wheels tightly constrain the versions of gast, tensorflow-estimator and scipy.
> +    # This code relaxes these requirements:
> +    substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py \
> +      --replace "tensorflow_estimator >= 2.1.0rc0, < 2.2.0" "tensorflow_estimator"  \
> +      --replace "gast == 0.2.2" "gast"  \
> +      --replace "scipy == 1.2.2" "scipy"
> +
> +    substituteInPlace ./unpacked/tensorflow*/tensorflow*.dist-info/METADATA  \

Note the lack of "_" here.

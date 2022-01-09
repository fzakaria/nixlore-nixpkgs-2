From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 21:57:48 +0000
Message-ID: <154117.rc780836813@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832406@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780836813
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch b/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/tensorflow_datasets/image_classification/corruptions.py
> ++++ b/tensorflow_datasets/image_classification/corruptions.py
> +@@ -35,7 +35,7 @@ FROST_FILENAMES = []
> + 
> + 
> + def _imagemagick_bin():
> +-  return 'imagemagick'  # pylint: disable=unreachable
> ++  return 'convert'  # pylint: disable=unreachable

All distributions I've checked (NixOS, Gentoo, Ubuntu) provide `convert` binary for ImageMagick 6.x and `magick` for ImageMagick 7.x (but with fallback link for `convert`). I have no idea where they've got `imagemagick` binary name from. Based on other evidence (see below) it's not clear whether this test worked any time recently?

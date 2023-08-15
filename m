From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 08:55:43 +0000
Message-ID: <249297.rc1294347791@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294347791
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/remove-import-imaug.patch b/pkgs/development/python-modules/paddleocr/remove-import-imaug.patch
> @@ -0,0 +1,20 @@
> [...]
> + from .make_border_map import MakeBorderMap
> + from .make_shrink_map import MakeShrinkMap
> + from .random_crop_data import EastRandomCropData, RandomCropImgMask
> +@@ -30,7 +29,6 @@ from .rec_img_aug import BaseDataAugmentation, RecAug, RecConAug, RecResizeImg,
> +     RFLRecResizeImg, SVTRRecAug
> + from .ssl_img_aug import SSLRotateResize
> + from .randaugment import RandAugment
> +-from .copy_paste import CopyPaste

These are paths from where `imgaug` was being imported. The `IaaAugment` and `CopyPaste` classes are reexported from this file, but unused by the code that runs the actual OCR on images. It probably breaks some of the OCR model creation tooling that PaddleOCR supposedly provides.

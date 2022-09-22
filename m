From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Thu, 22 Sep 2022 10:06:08 +0000
Message-ID: <192249.c1254807780@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1254807780
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt thanks for providing the test file.

A little update:
- Consuming this file with the docker image of paperless 1.8.0 will result in a OOM situation with 8GB limit
- Consuming this file with the docker image of paperless 1.9.0-beta.rc3 will *not* result in OOM. Maximum memory usage is around 5,7 GB
- Doing an OCR with `ocrmypdf` for just this testfile results in a memory usage of about 5,7 GB
- Doing an OCR on another scanned test page (different scanner, also 1 page only) results in only 1GB of memory usage with `ocrmypdf`

For now I suppose `ocrmypdf` has an issue with this particular PDF. Also an update to the newest version of paperless will reduce the memory footprint.

I'll do some more tests, though

EDIT:

Removing the `--deskew` flag from `ocrmypdf` will drastically reduce the memory usage. From the above test file, now only 3,1 GB are used.

For paperless, there is a setting ([`PAPERLESS_OCR_DESKEW=<bool>`](https://paperless-ngx.readthedocs.io/en/latest/configuration.html?highlight=ocrmypdf#ocr-settings)) which can deactivate this behavior. This can be used in nixos by adding it to  `services.paperless.extraConfig`

EDIT2:

Upgrading `ocrmypdf` to `14.0.0` does not impact memory usage

EDIT3:

- The consumption in `1.9.0-beta.rc3` is flaky. Sometimes the same document gets killed bei OOM with 8GB limit.
- This has only been happening with this single example PDF.
- When converting the problematic PDF to  `tiff` with `pdftocairo -tiff input.pdf output.tif` the memory usage stays well below 1GB!

So my conclusion for now is:

There are rare PDF files which cause a problem with the `ocrmypdf` pipeline (either with `unpaper`, `tesseract` or in `ocrmypdf`) with high memory usage. These can be countered by either increasing the available memory, or converting to `tiff`.

If anyone else has ideas to test: I am all ears ;-)

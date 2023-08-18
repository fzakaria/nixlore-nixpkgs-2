From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: init at 0.1.11
Date: Fri, 18 Aug 2023 18:43:51 +0000
Message-ID: <235797.c1684302663@nixpkgs.nixlore.dev>
In-Reply-To: <235797@nixpkgs.nixlore.dev>
References: <235797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235797#issuecomment-1684302663
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to use the OCR using the following commands:
```bash
$ nix shell github:Laurent2916/nixpkgs/manga-ocr#python3Packages.manga-ocr nixpkgs#slurp nixpkgs#grim
$ mkdir /tmp/manga-ocr-images/
$ manga_ocr --read_from=/tmp/manga-ocr-images --force_cpu=True &
2023-08-18 20:25:28.047 | INFO     | manga_ocr.ocr:__init__:13 - Loading OCR model from kha-white/manga-ocr-base
/nix/store/vqwl9q29aq5wrhmbjj4aqkdi9245yn81-python3.10-transformers-4.31.0/lib/python3.10/site-packages/transformers/models/vit/feature_extraction_vit.py:28: FutureWarning: The class ViTFeatureExtractor is deprecated and will be removed in version 5 of Transformers. Please use ViTImageProcessor instead.
2023-08-18 20:25:31.345 | INFO     | manga_ocr.ocr:__init__:22 - Using CPU
2023-08-18 20:25:31.790 | INFO     | manga_ocr.ocr:__init__:29 - OCR ready
2023-08-18 20:25:31.795 | INFO     | manga_ocr.run:run:108 - Reading from directory /tmp/manga-ocr-images

$ slurp -d | grim -g - /tmp/manga-ocr-images/screencap.png
2023-08-18  20:25:40.985 | INFO     | manga_ocr.run:process_and_write_results:30 - Text recognized in 0.420 s: おはようございます
```

Everything seems to be fine, are you able to run the OCR on CPU @teto ?

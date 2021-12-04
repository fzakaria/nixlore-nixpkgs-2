From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ng: unable to consume documents
Date: Sat, 04 Dec 2021 22:50:55 +0000
Message-ID: <148644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148644
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to consume a document from the web interface, it gets stuck at the `retrieving date from document...` message. When checking the log on the web interface, the last action taken by the service is to try to extract a thumbnail on the document:
```
[2021-12-04 23:41:27,912] [INFO] [paperless.consumer] Consuming 2021-11.pdf
[2021-12-04 23:41:27,914] [DEBUG] [paperless.consumer] Detected mime type: application/pdf
[2021-12-04 23:41:28,232] [DEBUG] [paperless.consumer] Parser: RasterisedDocumentParser
[2021-12-04 23:41:28,240] [DEBUG] [paperless.consumer] Parsing 2021-11.pdf...
[2021-12-04 23:41:29,696] [DEBUG] [paperless.parsing.tesseract] Extracted text from PDF file /tmp/paperless/paperless-upload-6dd23juo
[2021-12-04 23:41:30,902] [DEBUG] [paperless.parsing.tesseract] Calling OCRmyPDF with args: {'input_file': '/tmp/paperless/paperless-upload-6dd23juo', 'output_file': '/tmp/paperless/paperless-iajnwucf/archive.pdf', 'use_threads': True, 'jobs': 4, 'language': 'fra+eng', 'output_type': 'pdfa', 'progress_bar': False, 'skip_text': True, 'clean': True, 'deskew': True, 'rotate_pages': True, 'rotate_pages_threshold': 12.0, 'sidecar': '/tmp/paperless/paperless-iajnwucf/sidecar.txt'}
[2021-12-04 23:41:38,567] [DEBUG] [paperless.parsing.tesseract] Incomplete sidecar file: discarding.
[2021-12-04 23:41:39,485] [DEBUG] [paperless.parsing.tesseract] Extracted text from PDF file /tmp/paperless/paperless-iajnwucf/archive.pdf
[2021-12-04 23:41:39,485] [DEBUG] [paperless.consumer] Generating thumbnail for 2021-11.pdf...
[2021-12-04 23:41:39,496] [DEBUG] [paperless.parsing] Execute: convert -density 300 -scale 500x5000> -alpha remove -strip -auto-orient /tmp/paperless/paperless-iajnwucf/archive.pdf[0] /tmp/paperless/paperless-iajnwucf/convert.png
[2021-12-04 23:41:39,603] [WARNING] [paperless.parsing] Thumbnail generation with ImageMagick failed, falling back to ghostscript. Check your /etc/ImageMagick-x/policy.xml!
[2021-12-04 23:41:40,358] [DEBUG] [paperless.parsing] Execute: convert -density 300 -scale 500x5000> -alpha remove -strip -auto-orient /tmp/paperless/paperless-iajnwucf/gs_out.png /tmp/paperless/paperless-iajnwucf/convert_gs.png
[2021-12-04 23:41:40,514] [DEBUG] [paperless.parsing.tesseract] Execute: optipng -silent -o5 /tmp/paperless/paperless-iajnwucf/convert_gs.png -out /tmp/paperless/paperless-iajnwucf/thumb_optipng.png
```
When checking `paperless-ng-server.service` logs, I see the following:
```
Dec 04 23:41:27 <host> paperless-ng[3253581]: [2021-12-04 23:41:27,912] [INFO] [paperless.consumer] Consuming 2021-11.pdf
Dec 04 23:41:39 <host> paperless-ng[3253711]: convert: FailedToExecuteCommand `'gs' -sstdout=%stderr -dQUIET -dSAFER -dBATCH -dNOPAUSE -dNOPROMPT -dMaxBitmap=500000000 -dAlignToPixels=0 -dGridFitTT=2 '-sDEVICE=pngalpha' -dTextAlphaBits=4 -dGraphicsAlphaBits=4 '-r300x300' -dPrinted=false -dFirstPage=1 -dLastPage=1 '-sOutputFile=/tmp/magick-HbX9S-spfqTyOEEj33cQ3vf9UVIX86cf%d' '-f/tmp/magick-dGLRMN8hSMeQ-kU6yyU6vuSR47xkmqpF' '-f/tmp/magick-MRPGDjqndNXnDEGCerAyLYIgeADc7ZH3'' (32512) @ error/ghostscript-private.h/ExecuteGhostscriptCommand/74.
Dec 04 23:41:39 <host> paperless-ng[3253711]: convert: no images defined `/tmp/paperless/paperless-iajnwucf/convert.png' @ error/convert.c/ConvertImageCommand/3322.
Dec 04 23:41:39 <host> paperless-ng[3253581]: [2021-12-04 23:41:39,603] [WARNING] [paperless.parsing] Thumbnail generation with ImageMagick failed, falling back to ghostscript. Check your /etc/ImageMagick-x/policy.xml!
Dec 04 23:41:47 <host> paperless-ng[3253580]: 23:41:47 [Q] ERROR reincarnated worker Process-1:1 after death
Dec 04 23:41:47 <host> paperless-ng[3253740]: 23:41:47 [Q] INFO Process-1:5 ready for work at 3253740
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the service.
2. Try to upload a document through the web interface.

### Expected behavior

The document should be ingested without any errors.

### Screenshots

The stuck document ingestion:

![dashboard](https://user-images.githubusercontent.com/12465195/144726882-ad85de9a-92fa-4a53-9a24-b4151e462b8b.png)

### Additional context

It worked fine a month or so ago, so a recent change to any of `paperless`, `imagemagick`, `ghostscript` seems like a likely culprit.

### Notify maintainers

@erikarvstedt, @Flakebi.

### Metadata

System flake with pinned `nixpkgs`: https://github.com/ambroisie/nix-config/commit/555c474b88397da1e8d370175dcd5b190a73590e
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- @erikarvstedt 
- @Flakebi 
# a list of nixos modules affected by the problem
module:
- services.paperless-ng
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148644

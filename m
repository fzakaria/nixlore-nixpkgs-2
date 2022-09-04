From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 12:26:07 +0000
Message-ID: <189717.c1236327515@nixpkgs.nixlore.dev>
In-Reply-To: <189717@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#issuecomment-1236327515
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still the following error visible in the NixOS tests.

```
vm-test-run-paperless> subtest: Documents are consumed
vm-test-run-paperless> machine: waiting for success: (($(curl -u admin:admin -fs localhost:28981/api/documents/ | jq .count) == 2))
[   29.821756] paperless-ngx[1071]: [2022-09-04 12:21:28,810] [INFO] [paperless.consumer] Consuming doc.png
[   30.666513] paperless-ngx[1071]: [2022-09-04 12:21:29,655] [WARNING] [paperless.parsing.tesseract] Error while getting DPI from image /var/lib/paperless'
[   33.225031] paperless-ngx[1071]: [2022-09-04 12:21:32,213] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning: Invalid resolution 48 dpi. Using 70.
[   33.226829] paperless-ngx[1071]: [2022-09-04 12:21:32,213] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning. Invalid resolution 48 dpi. Using 70.
[   33.229178] paperless-ngx[1071]: [2022-09-04 12:21:32,213] [ERROR] [ocrmypdf._exec.tesseract] [tesseract] Error during processing.
[   34.208424] paperless-ngx[1071]: [2022-09-04 12:21:33,197] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning: Invalid resolution 48 dpi. Using 70.
[   34.633477] paperless-ngx[1153]: convert: FailedToExecuteCommand `'gs' -sstdout=%stderr -dQUIET -dSAFER -dBATCH -dNOPAUSE -dNOPROMPT -dMaxBitmap=5000000.
[   34.638537] paperless-ngx[1153]: convert: no images defined `/tmp/paperless/paperless-aid36n32/convert.webp' @ error/convert.c/ConvertImageCommand/3342.
[   34.656765] paperless-ngx[1071]: [2022-09-04 12:21:33,645] [WARNING] [paperless.parsing] Thumbnail generation with ImageMagick failed, falling back to g!
[   35.650601] paperless-ngx[1071]: [2022-09-04 12:21:34,639] [INFO] [paperless.consumer] Document 2005-10-16 doc consumption finished
[   35.653660] paperless-ngx[1071]: 12:21:34 [Q] INFO Process-1:1 stopped doing work
[   35.671751] paperless-ngx[1073]: 12:21:34 [Q] INFO Processed [doc.png]
[   38.267439] paperless-ngx[1070]: 12:21:37 [Q] INFO recycled worker Process-1:1
[   38.270700] paperless-ngx[1180]: 12:21:37 [Q] INFO Process-1:4 ready for work at 1180
[   38.271560] paperless-ngx[1180]: 12:21:37 [Q] INFO Process-1:4 processing [webdoc.png]
[   38.890814] paperless-ngx[1180]: [2022-09-04 12:21:37,879] [INFO] [paperless.consumer] Consuming webdoc.png
[   39.224800] paperless-ngx[1180]: [2022-09-04 12:21:38,213] [WARNING] [paperless.parsing.tesseract] Error while getting DPI from image /tmp/paperless/pap'
[   40.001992] paperless-ngx[1180]: [2022-09-04 12:21:38,990] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning: Invalid resolution 48 dpi. Using 70.
[   40.002783] paperless-ngx[1180]: [2022-09-04 12:21:38,990] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning. Invalid resolution 48 dpi. Using 70.
[   40.004080] paperless-ngx[1180]: [2022-09-04 12:21:38,990] [ERROR] [ocrmypdf._exec.tesseract] [tesseract] Error during processing.
[   40.756717] paperless-ngx[1180]: [2022-09-04 12:21:39,745] [WARNING] [ocrmypdf._exec.tesseract] [tesseract] Warning: Invalid resolution 48 dpi. Using 70.
[   41.041213] paperless-ngx[1224]: convert: FailedToExecuteCommand `'gs' -sstdout=%stderr -dQUIET -dSAFER -dBATCH -dNOPAUSE -dNOPROMPT -dMaxBitmap=5000000.
[   41.044443] paperless-ngx[1224]: convert: no images defined `/tmp/paperless/paperless-h13cqq46/convert.webp' @ error/convert.c/ConvertImageCommand/3342.
[   41.066114] paperless-ngx[1180]: [2022-09-04 12:21:40,054] [WARNING] [paperless.parsing] Thumbnail generation with ImageMagick failed, falling back to g!
[   41.985678] paperless-ngx[1180]: [2022-09-04 12:21:40,974] [INFO] [paperless.consumer] Document 2005-10-16 webdoc consumption finished
[   41.988824] paperless-ngx[1180]: 12:21:40 [Q] INFO Process-1:4 stopped doing work
[   41.998447] paperless-ngx[1073]: 12:21:40 [Q] INFO Processed [webdoc.png]

From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sun, 01 Oct 2023 08:02:29 +0000
Message-ID: <258152.c1741997163@nixpkgs.nixlore.dev>
In-Reply-To: <258152@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#issuecomment-1741997163
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258152` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python310Packages.paddleocr
- python310Packages.paddleocr.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- unstructured-api

  92 packages built:

- adl
- anime-downloader
- anime-downloader.dist
- apostrophe
- atomic-operator
- atomic-operator.dist
- creds
- creds.dist
- ibus-engines.uniemoji
- knowsmore
- knowsmore.dist
- ledger-autosync
- ledger-autosync.dist
- paperless-ngx
- paperwork
- paperwork.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.rapidfuzz
- python311Packages.rapidfuzz.dist
- python311Packages.syncedlyrics
- python311Packages.syncedlyrics.dist
- python311Packages.thefuzz
- python311Packages.thefuzz.dist
- python311Packages.trytond
- python311Packages.trytond.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- spotdl
- spotdl.dist
- sublime-music
- sublime-music.dist
- ulauncher
- ulauncher.dist

> **Note:** on the first run `autofaiss` failed to build due to a failing test in its dependency `arrow-cpp`. However the failure magically disappear when I try to reproduce it. Subsequent runs confirm the above `nixpkgs-review` result, with no failures.

<!-- Log for the failing `autofaiss` (due to the )
```console
error: builder for '/nix/store/srbw5sgzww3ysw4vpz3jvikprwp2w1wa-arrow-cpp-13.0.0.drv' failed with exit code 8;
       last 10 log lines:
       > arrow_substrait     =   0.19 sec*proc (1 test)
       > filesystem          =   1.01 sec*proc (3 tests)
       > parquet-tests       =   7.55 sec*proc (9 tests)
       > unittest            =  73.14 sec*proc (86 tests)
       >
       > Total Test time (real) =  36.70 sec
       >
       > The following tests FAILED:
       >        74 - arrow-ipc-read-write-test (Failed)
       > Errors while running CTest
       For full logs, run 'nix log /nix/store/srbw5sgzww3ysw4vpz3jvikprwp2w1wa-arrow-cpp-13.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/cn3jzc5950xlmzsg4ylg4v1j08na62j2-python3.10-pyarrow-13.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h0djk6c5q4xi4qv87hcv9y4l1k0xpbjm-python3.11-pyarrow-13.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zinpzaxlvd2m8mjysx8h55a08k8176fn-python3.10-embedding-reader-1.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1q8yz7wwf5ab3wz2wfnb619rk6x0hvg3-python3.11-embedding-reader-1.5.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vys5ax7j6r5wnjr598j65h0vw8jv5kwl-python3.10-autofaiss-2.15.8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cf87jjq0si5al1jg0jykall2z5id0shf-python3.11-autofaiss-2.15.8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k0hdpk0231d3h64pxx7bd85xvpq4yxi5-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xih0y6c6gnvl3i5b64i2jfz49yjfcl9-review-shell.drv' failed to build
```
I am not sure if the failure is related to our PR; I have checked that `autofaiss` builds fine on top of https://github.com/NixOS/nixpkgs/commit/c227dfeee8bb5941efe5c17cf9673c6e90a628a6 but not on top of master, so something is wrong between https://github.com/NixOS/nixpkgs/compare/c227dfeee8bb5941efe5c17cf9673c6e90a628a6...master
-->

**Note:** my laptop could not handle `nixpkgs-review` so it's actually run on github actions; see: https://github.com/bryango/nixpkgs-review-action/blob/master/build.sh

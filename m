From: "davidedapelo" <davidedapelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow, tensorboard, tensorboard-data-server
Date: Thu, 13 Jul 2023 16:42:51 +0000
Message-ID: <243066.rc1262814101@nixpkgs.nixlore.dev>
In-Reply-To: <243066.rc1261103754@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev> <243066.rc1261103754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066#discussion_r1262814101
X-GitHub-Login: davidedapelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -98,7 +98,7 @@ let
>  
>    tfFeature = x: if x then "1" else "0";
>  
> -  version = "2.11.1";

> Try to use exactly this fake hash: `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=`

That solves the problem with the hash, but I am experiencing problems with bazel:
```
  /build/source/third_party/repo.bzl:89:35: in <toplevel>
WARNING: Download from https://storage.googleapis.com/mirror.tensorflow.org/github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: storage.googleapis.com
WARNING: Download from https://github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
ERROR: An error occurred during the fetch of repository 'com_google_benchmark':
   Traceback (most recent call last):
        File "/build/source/third_party/repo.bzl", line 73, column 33, in _tf_http_archive_impl
                ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://storage.googleapis.com/mirror.tensorflow.org/github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz, https://github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz] to /build/output/external/com_google_benchmark/temp16390992179402712944/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz: Unknown host: github.com
ERROR: /build/source/WORKSPACE:15:14: fetching _tf_http_archive rule //external:com_google_benchmark: Traceback (most recent call last):
        File "/build/source/third_party/repo.bzl", line 73, column 33, in _tf_http_archive_impl
                ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://storage.googleapis.com/mirror.tensorflow.org/github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz, https://github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz] to /build/output/external/com_google_benchmark/temp16390992179402712944/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz: Unknown host: github.com
ERROR: no such package '@com_google_benchmark//bazel': java.io.IOException: Error downloading [https://storage.googleapis.com/mirror.tensorflow.org/github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz, https://github.com/google/benchmark/archive/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz] to /build/output/external/com_google_benchmark/temp16390992179402712944/f7547e29ccaed7b64ef4f7495ecfff1c9f6f3d03.tar.gz: Unknown host: github.com
INFO: Elapsed time: 2.114s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (0 packages loaded)
FAILED: Build did NOT complete successfully (0 packages loaded)

error: builder for '/nix/store/jm8ajbkmzj2qi3xhh3pjb2srp684qxyb-tensorflow-2.13.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zdm6wfqas80c6397cb9d7s9gfl5cslq4-python3.10-tensorflow-2.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/922vl5a33vdlv1q8y8afmm81bxlld18g-python3-3.10.12-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hx5l3nl28njyrwvzajgl976d5wq6vrsq-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rkrz2irf6r1gdxvldps76bhjhpkhzpsj-nixos-system-nixos-22.11.1069.cbe419ed4c8.drv' failed to build
```

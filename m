From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.tensorflow_2: 2.1.0 -> 2.3.0
Date: Sat, 01 Aug 2020 09:16:15 +0000
Message-ID: <94323.c667501118@nixpkgs.nixlore.dev>
In-Reply-To: <94323@nixpkgs.nixlore.dev>
References: <94323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94323#issuecomment-667501118
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails because it tries to download `rules_cc` during the build:
```
Repository rule tf_http_archive defined at:
  /build/source/third_party/repo.bzl:134:19: in <toplevel>
Loading: 0 packages loaded
    currently loading: tensorflow/tools/pip_package ... (2 packages)
    Fetching @rules_cc; fetching
WARNING: Download from https://storage.googleapis.com/mirror.tensorflow.org/github.com/bazelbuild/rules_cc/archive/01d4a48911d5e7591ecb1c06d3b8af47fe872371.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: storage.googleapis.com
Loading: 0 packages loaded
    currently loading: tensorflow/tools/pip_package ... (2 packages)
WARNING: Download from https://github.com/bazelbuild/rules_cc/archive/01d4a48911d5e7591ecb1c06d3b8af47fe872371.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
Loading: 0 packages loaded
    currently loading: tensorflow/tools/pip_package ... (2 packages)
ERROR: An error occurred during the fetch of repository 'rules_cc':
   java.io.IOException: Error downloading [https://storage.googleapis.com/mirror.tensorflow.org/github.com/bazelbuild/rules_cc/archive/01d4a48911d5e7591ecb1c06d3b8af47fe872371.zip, https://github.com/bazelbuild/rules_cc/archive/01d4a48911d5e7591ecb1c06d3b8af47fe872371.zip] to /build/output/external/rules_cc/01d4a48911d5e7591ecb1c06d3b8af47fe872371.zip: Unknown host: github.com
Loading: 0 packages loaded
```

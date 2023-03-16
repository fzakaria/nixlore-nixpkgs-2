From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Thu, 16 Mar 2023 16:28:41 +0000
Message-ID: <219778.c1472304335@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1472304335
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's `nccl_archive` info
```
# /build/source/WORKSPACE:38:14
_tf_http_archive(
  name = "nccl_archive",
  generator_name = "nccl_archive",
  generator_function = "workspace",
  sha256 = "d5f5243200d4e40683c56f04435bfd6defa379cb4f2b8c07b0f191df0f66c3d9",
  urls = ["https://storage.googleapis.com/mirror.tensorflow.org/github.com/nvidia/nccl/archive/v2.13.4-1.tar.gz", "https://github.com/nvidia/nccl/archive/v2.13.4-1.tar.gz"],
  strip_prefix = "nccl-2.13.4-1",
  patch_file = ["//third_party/nccl:archive.patch"],
  build_file = "//third_party:nccl/archive.BUILD",
)
# Rule nccl_archive instantiated at (most recent call last):
#   /build/source/WORKSPACE:38:14                                                                                                         in <toplevel>
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/tensorflow/workspace2.bzl:938:21 in workspace
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/tensorflow/workspace2.bzl:599:20 in _tf_repositories
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/third_party/repo.bzl:136:21      in tf_http_archive
# Rule _tf_http_archive defined at (most recent call last):
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/third_party/repo.bzl:89:35 in <toplevel>
```
and for `cudnn_frontend_archive`
```
# /build/source/WORKSPACE:38:14
_tf_http_archive(
  name = "cudnn_frontend_archive",
  generator_name = "cudnn_frontend_archive",
  generator_function = "workspace",
  sha256 = "6ca6e7d4affdff59c749865d6d0428c849968b0873a1d1b849f56d7be624f27b",
  urls = ["https://storage.googleapis.com/mirror.tensorflow.org/github.com/NVIDIA/cudnn-frontend/archive/refs/tags/v0.7.1.zip", "https://github.com/NVIDIA/cudnn-frontend/archive/refs/tags/v0.7.1.zip"],
  strip_prefix = "cudnn-frontend-0.7.1",
  patch_file = ["//third_party:cudnn_frontend_header_fix.patch"],
  build_file = "//third_party:cudnn_frontend.BUILD",
)
# Rule cudnn_frontend_archive instantiated at (most recent call last):
#   /build/source/WORKSPACE:38:14                                                                                                         in <toplevel>
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/tensorflow/workspace2.bzl:938:21 in workspace
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/tensorflow/workspace2.bzl:169:20 in _tf_repositories
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/third_party/repo.bzl:136:21      in tf_http_archive
# Rule _tf_http_archive defined at (most recent call last):
#   /build/.cache/bazel/_bazel_homeless-shelter/664ed89c9c1572b2edd071f7898c14a5/external/org_tensorflow/third_party/repo.bzl:89:35 in <toplevel>
```
looks like they come from tensorflow repo and either added conditionally on whether cuda is enabled, or maybe only used conditionally (didn't check if they'd appear in build directory if declared by not used).

Another thing I didn't investigate yet is why `deps` archive creation seems to be calling `bazel build`, sounds excessive. But maybe this way it can prune out unused external dependencies?

From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Thu, 20 Jan 2022 19:36:05 +0000
Message-ID: <153255.c1017854533@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1017854533
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok now I'm struck at
```
 nix log /nix/store/apbccx5ykgbwk7df05bxbl4rbay1ipsy-python3.9-mediapipe-0.8.9.drv
def-matcher: command not found
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/yadzixv1smh3wwiy39ypszj7bc4ckbkw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/third_party/stblib.BUILD
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
/nix/store/w1lsr2i37fr0mp1jya04nwa5nf5dxm2n-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/dist.py:498: UserWarning: The version specified ('dev') is an invalid version, this may not work as expected with newer versions of setuptools, pip, and PyPI. Please see PEP 440 for more details.
  warnings.warn(
running bdist_wheel
running build
running build_py
running build_binary_graphs
generating binarypb: mediapipe/modules/face_detection/face_detection_short_range_cpu
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
INFO: Repository rules_foreign_cc instantiated at:
  /build/source/WORKSPACE:42:13: in <toplevel>
Repository rule http_archive defined at:
  /build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/bazel_tools/tools/build_defs/repo/http.bzl:336:31: in <toplevel>
WARNING: Download from https://github.com/bazelbuild/rules_foreign_cc/archive/0.1.0.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
ERROR: An error occurred during the fetch of repository 'rules_foreign_cc':
   Traceback (most recent call last):
        File "/build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/bazel_tools/tools/build_defs/repo/http.bzl", line 111, column 45, in _http_archive_impl
                download_info = ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bazelbuild/rules_foreign_cc/archive/0.1.0.zip] to /build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/rules_foreign_cc/temp8576118004395141125/0.1.0.zip: Unknown host: github.com
ERROR: Error fetching repository: Traceback (most recent call last):
        File "/build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/bazel_tools/tools/build_defs/repo/http.bzl", line 111, column 45, in _http_archive_impl
                download_info = ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bazelbuild/rules_foreign_cc/archive/0.1.0.zip] to /build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/rules_foreign_cc/temp8576118004395141125/0.1.0.zip: Unknown host: github.com
ERROR: no such package '@rules_foreign_cc//': java.io.IOException: Error downloading [https://github.com/bazelbuild/rules_foreign_cc/archive/0.1.0.zip] to /build/source/.cache/bazel/_bazel_nixbld/664ed89c9c1572b2edd071f7898c14a5/external/rules_foreign_cc/temp8576118004395141125/0.1.0.zip: Unknown host: github.com
INFO: Elapsed time: 5.292s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (0 packages loaded)
```
How do you setup correctly Bazel?

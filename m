From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 5.2.0 -> 5.3.1
Date: Wed, 21 Sep 2022 09:11:31 +0000
Message-ID: <192089.c1253426600@nixpkgs.nixlore.dev>
In-Reply-To: <192089@nixpkgs.nixlore.dev>
References: <192089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192089#issuecomment-1253426600
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin tensorflow fails on something else about libtool
```
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
Analyzing: 2 targets (256 packages loaded, 4545 targets configured)
    currently loading: @llvm-project//mlir ... (34 packages)
ERROR: /DEFAULT.WORKSPACE.SUFFIX:519:13: fetching cc_autoconf rule //external:local_config_cc: Traceback (most recent call last):
        File "/private/tmp/nix-build-tensorflow-2.10.0-rc0-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/cc_configure.bzl", line 127, column 33, in cc_autoconf_impl
                configure_unix_toolchain(repository_ctx, cpu_value, overriden_tools)
        File "/private/tmp/nix-build-tensorflow-2.10.0-rc0-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 375, column 46, in configure_unix_toolchain
                overriden_tools["ar"] = _find_generic(repository_ctx, "libtool", "LIBTOOL", overriden_tools)
        File "/private/tmp/nix-build-tensorflow-2.10.0-rc0-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 306, column 32, in _find_generic
                auto_configure_fail(msg)
        File "/private/tmp/nix-build-tensorflow-2.10.0-rc0-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/lib_cc_configure.bzl", line 112, column 9, in auto_configure_fail
                fail("\n%sAuto-Configuration Error:%s %s\n" % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
Analyzing: 2 targets (256 packages loaded, 4545 targets configured)
```

From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sat, 26 Nov 2022 10:58:26 +0000
Message-ID: <201997.c1328024752@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328024752
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle It fails to build on my aarch-64-darwin machine:
```console
An error occurred during the fetch of repository 'local_config_cc':
   Traceback (most recent call last):
        File "/private/tmp/nix-build-tensorflow-2.10.1-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/cc_configure.bzl", line 127, column 33, in cc_autoconf_impl
                configure_unix_toolchain(repository_ctx, cpu_value, overriden_tools)
        File "/private/tmp/nix-build-tensorflow-2.10.1-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 375, column 46, in configure_unix_toolchain
                overriden_tools["ar"] = _find_generic(repository_ctx, "libtool", "LIBTOOL", overriden_tools)
        File "/private/tmp/nix-build-tensorflow-2.10.1-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 306, column 32, in _find_generic
                auto_configure_fail(msg)
        File "/private/tmp/nix-build-tensorflow-2.10.1-deps.tar.gz.drv-0/output/external/bazel_tools/tools/cpp/lib_cc_configure.bzl", line 112, column 9, in auto_configure_fail
                fail("\n%sAuto-Configuration Error:%s %s\n" % (red, no_color, msg))
Error in fail: 
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
```

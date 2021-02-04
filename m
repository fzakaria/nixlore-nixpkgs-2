From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bazel: add execlog parser
Date: Thu, 04 Feb 2021 23:57:10 +0000
Message-ID: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://docs.bazel.build/versions/master/remote-execution-caching-debug.html advises to build the execlog parser to troubleshoot bazel cache issues. I would like to add it to our bazel packaging. So far fails with
```
Analyzing: 2 targets (28 packages loaded, 323 targets configured)
    currently loading: src/main/protobuf
    Fetching @com_google_protobuf; fetching
WARNING: Download from https://mirror.bazel.build/github.com/protocolbuffers/protobuf/archive/v3.13.0.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: mirror.bazel.build
Analyzing: 2 targets (28 packages loaded, 323 targets configured)
    currently loading: src/main/protobuf
WARNING: Download from https://github.com/protocolbuffers/protobuf/archive/v3.13.0.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
Analyzing: 2 targets (28 packages loaded, 323 targets configured)
    currently loading: src/main/protobuf
ERROR: An error occurred during the fetch of repository 'com_google_protobuf':
   Traceback (most recent call last):
        File "/build/bazel_src/tools/build_defs/repo/http.bzl", line 111, column 45, in _http_archive_impl
                download_info = ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://mirror.bazel.build/github.com/protocolbuffers/protobuf/archive/v3.13.0.tar.gz, https://github.com/protocolbuffers/protobuf/archive/v3.13.0.tar.gz] to /build/tmp.Yby7S1DIZl/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/com_google_protobuf/temp12648161410897702521/v3.13.0.tar.gz: Unknown host: github.com
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111975
base-commit: 1af2af99ff354239b53bb9b5c9c689e236e06085

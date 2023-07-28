From: "Dmitry Ivankov" <dmitry.ivankov@cognite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_6.updater: add more comments
Date: Fri, 28 Jul 2023 11:17:09 +0000
Message-ID: <245856.patch.cbeb3491b71c@nixpkgs.nixlore.dev>
In-Reply-To: <245856@nixpkgs.nixlore.dev>
References: <245856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245856/commits/cbeb3491b71ce8fe51700a372ba5286866bda924
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix potential failures like following when bumping the version
```
Traceback (most recent call last):
  File "/nix/store/6k91h3s5gci716k82a6jl8lm5h169zdb-update-srcDeps.py", line 36, in <module>
    exec(sys.stdin.read())
  File "<string>", line 1
    ERROR: The project you're trying to build requires Bazel 6.2.1 (specified in /nix/store/7vkxp7qbd0h2q5pxi53l49ryhdmfzdai-updater-sources/.bazelversion), but it wasn't found in /nix/store/0mhk7af6g6y6phmp6dc4f73rlbv81lq6-bazel-6.1.2/bin.
```
Related to https://github.com/bazelbuild/bazel/issues/18189
bazel dist archive specifies recommended version to build bazel with if we bootstrap from previous bazel rather than without bazel.

Nixpkgs builds bazel without bazel, but the updater helper script needs bazel to simplify srcDeps.json updates. This helper script uses `bazel query` and it may complain about .bazelversion, but quite likely to simply query deps any reasonably recent version will do, so let's mention a way to override the complaint.
---
 pkgs/development/tools/build-managers/bazel/bazel_6/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index 1424817edc90..a1143d7bdb70 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -36,6 +36,7 @@ let
   # 1. export BAZEL_SELF=$(nix-build -A bazel_6)
   # 2. update version and hash for sources above
   # 3. `eval $(nix-build -A bazel_6.updater)`
+  #    If it complains about incompatible version, try export USE_BAZEL_VERSION=<version of BAZEL_SELF>
   # 4. add new dependencies from the dict in ./src-deps.json if required by failing build
   srcDeps = lib.attrsets.attrValues srcDepsSet;
   srcDepsSet =

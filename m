From: "r2r-dev" <39031033+r2r-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] bazel_5: Explicitly add a dependency on bazel-rc
Date: Sat, 22 Jan 2022 00:09:59 +0000
Message-ID: <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
In-Reply-To: <156110@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110/commits/ed55d1f607ddc5e35a24b8dbf90283f0c6f1240d
X-GitHub-Login: r2r-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Uri Baghin <uri@canva.com>
---
 .../tools/build-managers/bazel/bazel_5/default.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
index 3148c24c5b0a..8770174ab26c 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
@@ -655,6 +655,10 @@ stdenv.mkDerivation rec {
   postFixup = ''
     mkdir -p $out/nix-support
     echo "${defaultShellPath}" >> $out/nix-support/depends
+    # The string literal specifying the path to the bazel-rc file is sometimes
+    # stored non-contiguously in the binary due to gcc optimisations, which leads
+    # Nix to miss the hash when scanning for dependencies
+    echo "${bazelRC}" >> $out/nix-support/depends
   '' + lib.optionalString stdenv.isDarwin ''
     echo "${cctools}" >> $out/nix-support/depends
   '';

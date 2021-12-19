From: "Yves-Stan Le Cornec" <yves.stan.lecornec@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/89] bazel_4: add which binary to test buildInputs
Date: Sun, 19 Dec 2021 11:33:59 +0000
Message-ID: <151300.patch.d7f6bd9adc60@nixpkgs.nixlore.dev>
In-Reply-To: <151300@nixpkgs.nixlore.dev>
References: <151300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151300/commits/d7f6bd9adc60d2be75dc7b9d076ea8745ce9de85
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The which binary is used by the tests to find python location from the PATH.
---
 pkgs/development/tools/build-managers/bazel/bazel_4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
index 3328ec89c823..5d4c53bf4a8c 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
@@ -240,7 +240,7 @@ stdenv.mkDerivation rec {
       runLocal = name: attrs: script:
       let
         attrs' = removeAttrs attrs [ "buildInputs" ];
-        buildInputs = [ python3 ] ++ (attrs.buildInputs or []);
+        buildInputs = [ python3 which ] ++ (attrs.buildInputs or []);
       in
       runCommandCC name ({
         inherit buildInputs;

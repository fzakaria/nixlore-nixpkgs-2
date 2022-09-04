From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxslt: fix cross compilation
Date: Sun, 04 Sep 2022 19:20:51 +0000
Message-ID: <189766.patch.93445a8cb23e@nixpkgs.nixlore.dev>
In-Reply-To: <189766@nixpkgs.nixlore.dev>
References: <189766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189766/commits/93445a8cb23efdb9259809d3c5e12cb59df98c8b
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation is already prepared to disable python
if buildPlatform != targetPlatform.
Additionally, the configure of libxslt needs to be told
`--without-python` to not look for the python interpreter.
---
 pkgs/development/libraries/libxslt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index a8ed68b088bd..00f4cb9d881e 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
     "--without-debugger"
   ] ++ lib.optionals pythonSupport [
     "--with-python=${python}"
+  ] ++ lib.optionals (!pythonSupport) [
+    "--without-python"
   ] ++ lib.optionals (!cryptoSupport) [
     "--without-crypto"
   ];

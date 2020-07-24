From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneDNN: compile without -msse4.1
Date: Fri, 24 Jul 2020 07:23:20 +0000
Message-ID: <93747.patch.8af1c4d03dde@nixpkgs.nixlore.dev>
In-Reply-To: <93747@nixpkgs.nixlore.dev>
References: <93747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93747/commits/8af1c4d03ddea0e654a96ca7e5c7cee0e1340547
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oneDNN/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/oneDNN/default.nix b/pkgs/development/libraries/oneDNN/default.nix
index c20a06fc6bc4..80daf83de83d 100644
--- a/pkgs/development/libraries/oneDNN/default.nix
+++ b/pkgs/development/libraries/oneDNN/default.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  cmakeFlags = [
+    # oneDNN compiles with -msse4.1 by default, but not all x86_64
+    # CPUs support SSE 4.1.
+    "-DDNNL_ARCH_OPT_FLAGS="
+  ];
+
   # The test driver doesn't add an RPath to the build libdir
   preCheck = ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/src

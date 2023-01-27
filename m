From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credslayer: add missing input for tests
Date: Fri, 27 Jan 2023 12:03:46 +0000
Message-ID: <212946.patch.f9989bda9104@nixpkgs.nixlore.dev>
In-Reply-To: <212946@nixpkgs.nixlore.dev>
References: <212946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212946/commits/f9989bda910438e777340d96c8c50de9b7334d3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/credslayer/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/credslayer/default.nix b/pkgs/tools/security/credslayer/default.nix
index c8e403f3b9e5..7d9d67577930 100644
--- a/pkgs/tools/security/credslayer/default.nix
+++ b/pkgs/tools/security/credslayer/default.nix
@@ -21,8 +21,9 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    wireshark-cli
+    py
     pytestCheckHook
+    wireshark-cli
   ];
 
   pytestFlagsArray = [

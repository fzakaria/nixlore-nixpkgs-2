From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-review: apply upstream patch
Date: Mon, 22 May 2023 18:44:36 +0000
Message-ID: <233468.patch.73940affc170@nixpkgs.nixlore.dev>
In-Reply-To: <233468@nixpkgs.nixlore.dev>
References: <233468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233468/commits/73940affc170792216a4d44005af16393eb60420
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixpkgs-review/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index 55e2a3078593..b0648b9bf857 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3
 , fetchFromGitHub
+, fetchpatch
 
 , bubblewrap
 , nix-output-monitor
@@ -23,6 +24,14 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-9fdoTKaYfqsAXysRwgLq44UrmOGlr5rjF5Ge93PcHDk=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-detection-of-broken-packages.patch";
+      url = "https://github.com/Mic92/nixpkgs-review/commit/1e67afb01e3a16bba617c3bb14752797c730a450.patch";
+      hash = "sha256-71pbcg+nFRUZZxpPKH93EFzyrAG3wVWMaCVIvgLaTH0=";
+    })
+  ];
+
   makeWrapperArgs =
     let
       binPath = [ nix git ]

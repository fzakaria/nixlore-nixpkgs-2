From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] virtualbox: install UnattendedTemplates
Date: Fri, 25 Aug 2023 21:04:18 +0000
Message-ID: <251450.patch.97d11e3c5d04@nixpkgs.nixlore.dev>
In-Reply-To: <251450@nixpkgs.nixlore.dev>
References: <251450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251450/commits/97d11e3c5d044f286606dee7836d5579b5b1b5c3
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix automated/unattended guest installs by having the missing templates
where virtualbox expects them.

Fixes #247807.

(cherry picked from commit fcb2abcb9c94d3db952a2ef1dafd752f0abf32e9)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 38eb794426fe5..b814386067227 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -212,6 +212,9 @@ in stdenv.mkDerivation {
     ''}
 
     cp -rv out/linux.*/${buildType}/bin/src "$modsrc"
+
+    mkdir -p "$out/share/virtualbox"
+    cp -rv src/VBox/Main/UnattendedTemplates "$out/share/virtualbox"
   '';
 
   preFixup = optionalString (!headless) ''

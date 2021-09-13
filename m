From: "Cole Helbling" <cole.helbling@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earlybird: install module configuration
Date: Mon, 13 Sep 2021 15:48:20 +0000
Message-ID: <137658.patch.0fa6ccf66a9b@nixpkgs.nixlore.dev>
In-Reply-To: <137658@nixpkgs.nixlore.dev>
References: <137658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137658/commits/0fa6ccf66a9ba6c2029c57878b4771800509e376
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/earlybird/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/security/earlybird/default.nix b/pkgs/tools/security/earlybird/default.nix
index 30916acda720..d24601895d0d 100644
--- a/pkgs/tools/security/earlybird/default.nix
+++ b/pkgs/tools/security/earlybird/default.nix
@@ -17,6 +17,13 @@ buildGoModule {
 
   vendorSha256 = "oSHBR1EvK/1+cXqGNCE9tWn6Kd/BwNY3m5XrKCAijhA=";
 
+  # install module configuration
+  postFixup = ''
+    mkdir -p $out/share/earlybird
+    cp -a config $out/share/earlybird
+    cp .ge_ignore $out/share/earlybird
+  '';
+
   meta = with lib; {
     description = "A sensitive data detection tool capable of scanning source code repositories for passwords, key files, and more";
     homepage = "https://github.com/americanexpress/earlybird";

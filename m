From: =?utf-8?q?Patryk_Nied=C5=BAwiedzi=C5=84ski?= <pniedzwiedzinski19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amfora: Add desktop file
Date: Mon, 12 Oct 2020 06:42:37 +0000
Message-ID: <100294.patch.aff9d6fcc766@nixpkgs.nixlore.dev>
In-Reply-To: <100294@nixpkgs.nixlore.dev>
References: <100294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100294/commits/aff9d6fcc766a6628a660a041ae11b54082c50ff
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add .desktop that contains mime type for gemini protocol
---
 pkgs/applications/networking/browsers/amfora/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/amfora/default.nix b/pkgs/applications/networking/browsers/amfora/default.nix
index 2772cb6d987d..eaea5f12b872 100644
--- a/pkgs/applications/networking/browsers/amfora/default.nix
+++ b/pkgs/applications/networking/browsers/amfora/default.nix
@@ -13,6 +13,11 @@ buildGoModule rec {
 
   vendorSha256 = "10f3bh3r3jc1185r8r1ihg8rprdpl8qwg5b6wqwsda96ydkbpi2b";
 
+  postInstall = ''
+    sed -i "s:amfora:$out/bin/amfora:" amfora.desktop
+    install -Dm644 amfora.desktop -t $out/share/applications
+  '';
+
   doCheck = false;
 
   meta = with lib; {

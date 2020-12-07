From: "Aamaruvi Yogamani" <38222826+Technical27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openrgb: add udev rules
Date: Mon, 07 Dec 2020 18:00:04 +0000
Message-ID: <106264.patch.437fd4b3f286@nixpkgs.nixlore.dev>
In-Reply-To: <106264@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264/commits/437fd4b3f2867b0eff761abaa42aa85cb3467ed5
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev rules give user access to supported devices.
---
 pkgs/applications/misc/openrgb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
index 0f16809d0b20..b703c4e8eab3 100644
--- a/pkgs/applications/misc/openrgb/default.nix
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -17,6 +17,9 @@ mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
     cp openrgb $out/bin
+
+    mkdir -p $out/etc/udev/rules.d
+    cp 60-openrgb.rules $out/etc/udev/rules.d
   '';
 
   doInstallCheck = true;

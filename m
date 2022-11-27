From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moar: add ldflags for proper version output
Date: Sun, 27 Nov 2022 07:16:49 +0000
Message-ID: <203199.patch.dbe94c329439@nixpkgs.nixlore.dev>
In-Reply-To: <203199@nixpkgs.nixlore.dev>
References: <203199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203199/commits/dbe94c329439f35b7df9a38b77ee232654119604
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/moar/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/moar/default.nix b/pkgs/tools/misc/moar/default.nix
index 442b69a471e1..8c7a8ffe3017 100644
--- a/pkgs/tools/misc/moar/default.nix
+++ b/pkgs/tools/misc/moar/default.nix
@@ -19,6 +19,11 @@ buildGoModule rec {
     installManPage ./moar.1
   '';
 
+  ldflags = [
+    "-s" "-w"
+    "-X" "main.versionString=v${version}"
+  ];
+
   meta = with lib; {
     description = "Nice-to-use pager for humans";
     homepage = "https://github.com/walles/moar";

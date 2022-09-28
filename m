From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefont_ttf: fix build
Date: Wed, 28 Sep 2022 22:45:59 +0000
Message-ID: <193420.patch.f9bbe9a03c61@nixpkgs.nixlore.dev>
In-Reply-To: <193420@nixpkgs.nixlore.dev>
References: <193420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193420/commits/f9bbe9a03c619bc15ec1f32494034fc4e80718c2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/freefont-ttf/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/freefont-ttf/default.nix b/pkgs/data/fonts/freefont-ttf/default.nix
index 5934ec3589ac..2b3270d30d91 100644
--- a/pkgs/data/fonts/freefont-ttf/default.nix
+++ b/pkgs/data/fonts/freefont-ttf/default.nix
@@ -6,8 +6,11 @@ fetchzip rec {
   url = "mirror://gnu/freefont/${name}.zip";
 
   postFetch = ''
-    mkdir -p $out/share/fonts
-    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
+    pushd "$out"
+    mkdir -p share/fonts/truetype
+    mv *.ttf share/fonts/truetype
+    rm AUTHORS COPYING CREDITS ChangeLog INSTALL README TROUBLESHOOTING USAGE
+    popd
   '';
 
   sha256 = "0h0x2hhr7kvjiycf7fv800xxwa6hcpiz54bqx06wsqc7z61iklvd";

From: "efim" <efim.wool@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playfair-display: initial at version 1.202
Date: Sun, 10 Oct 2021 13:28:07 +0000
Message-ID: <141181.patch.d5803d6aecb7@nixpkgs.nixlore.dev>
In-Reply-To: <141181@nixpkgs.nixlore.dev>
References: <141181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141181/commits/d5803d6aecb726befb73eda9d292b914137a60ec
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/playfair-display/default.nix | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/fonts/playfair-display/default.nix

diff --git a/pkgs/data/fonts/playfair-display/default.nix b/pkgs/data/fonts/playfair-display/default.nix
new file mode 100644
index 000000000000..4fca298f6d5c
--- /dev/null
+++ b/pkgs/data/fonts/playfair-display/default.nix
@@ -0,0 +1,39 @@
+{ lib, fetchFromGitHub }:
+
+let
+  version = "unstable-2021-10-10";
+  pname = "playfair-display";
+in fetchFromGitHub rec {
+  rev = "7ae68c5da1c379fec062735cd702473fe3fb11f6";
+  name = "${pname}-${version}";
+  owner = "clauseggers";
+  repo = "Playfair-Display";
+  sha256 = "KYiC3TNV8361VNKvMtkGATf4X/uIVAp9MqyuLMWm0sI=";
+
+  postFetch = ''
+    tar -xf $downloadedFile
+    mkdir -p $out/share/fonts/truetype
+    cp */fonts/TTF/*.ttf $out/share/fonts/truetype
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/clauseggers/Playfair-Display";
+    description = "An Open Source typeface family for display and titling use";
+    longDescription = ''
+      Playfair is a transitional design. As the name indicates, Playfair
+      Display is well suited for titling and head­lines.
+
+      Playfair includes a full set of small-caps, common ligatures, and
+      discretionary ligatures. For Polish, a set of alternate diacritical
+      characters designed with ‘kreska’s are included. All European lan­guages using
+      the latin script are supported. A set of eight arrow devices are also
+      included.
+
+      Playfair Display also cover the cyrillic glyphs used in Bulgarian,
+      Belarusian, Russian, Bosnian/Serbian (including Serbian morphology for б),
+      and Ukrainian.
+    '';
+    license = licenses.ofl;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 424046b942b7..0935f86d5207 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23125,6 +23125,8 @@ with pkgs;
     inherit (mate) marco;
   };
 
+  playfair-display = callPackage ../data/fonts/playfair-display { };
+
   poly = callPackage ../data/fonts/poly { };
 
   polytopes_db = callPackage ../data/misc/polytopes_db { };

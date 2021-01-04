From: "Malte Voos" <malte@malvo.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakounePlugins.kak-idris: init at 2020-12-29
Date: Mon, 04 Jan 2021 17:51:22 +0000
Message-ID: <108409.patch.ec831b12a89a@nixpkgs.nixlore.dev>
In-Reply-To: <108409@nixpkgs.nixlore.dev>
References: <108409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108409/commits/ec831b12a89a2aeb7ece6973a98bff20ca9c8586
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/default.nix       |  1 +
 .../editors/kakoune/plugins/kak-idris.nix     | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune/plugins/kak-idris.nix

diff --git a/pkgs/applications/editors/kakoune/plugins/default.nix b/pkgs/applications/editors/kakoune/plugins/default.nix
index 168c1d06b31e..e3cb1a3ab03a 100644
--- a/pkgs/applications/editors/kakoune/plugins/default.nix
+++ b/pkgs/applications/editors/kakoune/plugins/default.nix
@@ -8,6 +8,7 @@
   kak-auto-pairs = pkgs.callPackage ./kak-auto-pairs.nix { };
   kak-buffers = pkgs.callPackage ./kak-buffers.nix { };
   kak-fzf = pkgs.callPackage ./kak-fzf.nix { };
+  kak-idris = pkgs.callPackage ./kak-idris.nix { };
   kak-plumb = pkgs.callPackage ./kak-plumb.nix { };
   kak-powerline = pkgs.callPackage ./kak-powerline.nix { };
   kak-prelude = pkgs.callPackage ./kak-prelude.nix { };
diff --git a/pkgs/applications/editors/kakoune/plugins/kak-idris.nix b/pkgs/applications/editors/kakoune/plugins/kak-idris.nix
new file mode 100644
index 000000000000..b5e272b1e02d
--- /dev/null
+++ b/pkgs/applications/editors/kakoune/plugins/kak-idris.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, idris2, nodejs }:
+stdenv.mkDerivation {
+  name = "kak-idris";
+  version = "2020-12-29";
+
+  src = fetchFromGitHub {
+    owner = "stoand";
+    repo = "kakoune-idris";
+    rev = "1acdfb5d89e3951ae4bdf4a5fa2377b36448083d";
+    sha256 = "06qny8790j9d7vjs0pfyw71xvc6hmkjl8ssi483mbwbxs0zv6j9r";
+  };
+
+  patchPhase = ''
+    sed -i 's \bnode\b ${nodejs}/bin/node g' idris.kak
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/kak/autoload/plugins
+    cp -r . $out/share/kak/autoload/plugins/idris
+  '';
+
+  meta = with stdenv.lib;
+  { description = "Idris Highlighting and IDE Actions for Kakoune";
+    homepage = "https://github.com/stoand/kakoune-idris";
+    maintainers = with maintainers; [ malvo ];
+    platform = platforms.all;
+  };
+}

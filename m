From: "Joris Blanken" <jorisblanken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-cursors init at 1.0
Date: Sat, 26 Dec 2020 04:18:24 +0000
Message-ID: <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
In-Reply-To: <107609@nixpkgs.nixlore.dev>
References: <107609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107609/commits/94a94459c4db6374668201d5ab7e155992749702
X-GitHub-Login: JorisBlanken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/vimix-cursors/default.nix | 56 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/data/icons/vimix-cursors/default.nix

diff --git a/pkgs/data/icons/vimix-cursors/default.nix b/pkgs/data/icons/vimix-cursors/default.nix
new file mode 100644
index 000000000000..d58e5a4f54a8
--- /dev/null
+++ b/pkgs/data/icons/vimix-cursors/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, fetchFromGitHub, fetchpatch, xcursorgen, python3Packages, bash }:
+
+stdenv.mkDerivation rec {
+  pname = "vimix-cursors";
+  version = "2020-02-24";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Vimix-cursors";
+    rev = version;
+    sha256 = "0bij0x916lbxph28i3d4hz5l6mzk5fa68mf21jnl7y9rpxx07xsd";
+  };
+
+  nativeBuildInputs = [ python3Packages.cairosvg xcursorgen ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/vinceliuice/Vimix-cursors/commit/b39d0b41e296cdd0c540078aeda72e9711f0406e.patch";
+      sha256 = "1gh4prb8n5i5njdifgz71pgj4nw45xc23iggnlf9r5n1y3n0w6vc";
+    })
+    (fetchpatch {
+      url = "https://github.com/vinceliuice/Vimix-cursors/commit/a4e5d9d98e855db903629cf9ff9e56138d0aef96.patch";
+      sha256 = "1wcz6m3jjzx47qh6m571bn6fpbqqc7kmxd0j8iimj850gavip28w";
+    })
+    (fetchpatch {
+      url = "https://github.com/vinceliuice/Vimix-cursors/commit/89d75d3d942a07c90b04404bb8dd5a346e2261fe.patch";
+      sha256 = "0qklgdhsp1lvscx1kf0rgqa7k2h5fiwgjkyj44mq6vkr0770zlb9";
+    })
+    (fetchpatch {
+      url = "https://github.com/vinceliuice/Vimix-cursors/commit/bc42481f3a7b412c8ef792fac39af560c6064f99.patch";
+      sha256 = "1gx7gqnbq0xphbm8g68b7skiwsjxsca07n1w986b24bywv0f1kav";
+    })
+    (fetchpatch {
+      url = "https://github.com/vinceliuice/Vimix-cursors/commit/bcc7a56c2b02ee1a13214e654f97fb7ec2d5b7d9.patch";
+      sha256 = "1fp4qqy925c2i4zjka23hi506f2f3naq9v5jnnd93fzyzmfyq47h";
+    })
+  ];
+
+  buildPhase = ''
+    HOME=$TMP ${bash}/bin/bash ./build.sh
+  '';
+
+  installPhase = ''
+    install -dm 0755 $out/share/icons
+    cp -pr dist $out/share/icons/Vimix-cursors
+    cp -pr dist-white $out/share/icons/Vimix-cursors-white
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Vimix cursors";
+    homepage = "https://github.com/vinceliuice/Vimix-cursors";
+    license = licenses.gpl3Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d23f291175be..92596a5375b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20244,6 +20244,8 @@ in
 
   victor-mono = callPackage ../data/fonts/victor-mono { };
 
+  vimix-cursors = callPackage ../data/icons/vimix-cursors { };
+
   vimix-gtk-themes = callPackage ../data/themes/vimix {};
 
   vistafonts = callPackage ../data/fonts/vista-fonts { };

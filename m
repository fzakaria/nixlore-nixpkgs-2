From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttf-twemoji: init at 14.0.2
Date: Wed, 18 Jan 2023 23:20:11 +0000
Message-ID: <211477.patch.6b8857d89145@nixpkgs.nixlore.dev>
In-Reply-To: <211477@nixpkgs.nixlore.dev>
References: <211477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211477/commits/6b8857d89145ea68374e7ac6de24eb2ad4a90796
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ttf-twemoji/default.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/data/fonts/ttf-twemoji/default.nix

diff --git a/pkgs/data/fonts/ttf-twemoji/default.nix b/pkgs/data/fonts/ttf-twemoji/default.nix
new file mode 100644
index 000000000000..913e824f7988
--- /dev/null
+++ b/pkgs/data/fonts/ttf-twemoji/default.nix
@@ -0,0 +1,43 @@
+{ lib
+  , mkDerivation
+  , fetchurl
+  , rpm
+  , cpio
+}:
+
+let
+  _fedrel = "2.fc37";
+in
+mkDerivation rec {
+  pname = "ttf-twemoji";
+  version = "14.0.2";
+
+  src = fetchurl {
+    url = "https://kojipkgs.fedoraproject.org/packages/twitter-twemoji-fonts/${version}/${_fedrel}/noarch/twitter-twemoji-fonts-${version}-${_fedrel}.noarch.rpm";
+    hash = "sha256-GK7JZzHs/9gSViSTPPv3V/LFfdGzj4F50VO5HSqs0VE=";
+  };
+
+  nativeBuildInputs = [
+    rpm
+    cpio
+  ];
+
+  unpackPhase = ''
+    rpm2cpio $src | cpio -i --make-directories
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm755 usr/share/fonts/twemoji/Twemoji.ttf $out/share/fonts/truetype/Twemoji.ttf
+  '';
+
+  meta = with lib; {
+    description = "Twitter Color Emoji for everyone.";
+    homepage = "https://github.com/twitter/twemoji";
+    license = with licenses; [ cc-by-40 mit ];
+    maintainers = with maintainers; [ elnudev ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85283beb7067..9f83a5c8c5c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27554,6 +27554,8 @@ with pkgs;
 
   ttf-tw-moe = callPackage ../data/fonts/ttf-tw-moe { };
 
+  ttf-twemoji = callPackage ../data/fonts/ttf-twemoji { };
+
   twemoji-color-font = callPackage ../data/fonts/twemoji-color-font { };
 
   twitter-color-emoji = callPackage ../data/fonts/twitter-color-emoji { };

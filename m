From: "Arya K" <aryakiran@zohomail.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add a package for ble.sh
Date: Sat, 19 Feb 2022 08:11:43 +0000
Message-ID: <160857.patch.63ccd0b0bba0@nixpkgs.nixlore.dev>
In-Reply-To: <160857@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857/commits/63ccd0b0bba0049d189b28f906a4f84859373643
X-GitHub-Login: gi-yt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/blesh/default.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/misc/blesh/default.nix

diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
new file mode 100644
index 000000000000..10533acf4bfc
--- /dev/null
+++ b/pkgs/misc/blesh/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchgit }:
+stdenv.mkDerivation rec {
+  pname = "blesh";
+  version = "0.3.3"; 
+
+  src = pkgs.fetchgit {
+    url = "https://github.com/akinomyoga/ble.sh.git";
+    rev = "398e404d624ef6365d9175882e24f6e180d8b6b2";
+    sha256 = "09i6a45lcd8gb0397hcffwsc5fqam8f7wk2yw9qgjjrb7i9n1235";
+  };
+  configurePhase = ''
+ mkdir contrib/.git 
+'';
+  installPhase = ''
+    mkdir -p $out/share/doc
+    mv out/doc $out/share/doc/blesh
+    mv out $out/share/blesh
+  '';
+
+ meta = with lib; {
+    homepage = "https://github.com/akinomyoga/ble.sh";
+    description = "A full-featured line editor written in pure Bash";
+    longDescription = "A full-featured line editor written in pure Bash with Syntax highlighting, auto suggestions, vim modes, etc. in Bash interactive sessions! ";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ aryak ];
+    platforms = platforms.linux;
+  };
+}

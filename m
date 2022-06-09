From: "David Tchekachev" <contact@tchekda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfrankenstein: init at 0.9.1
Date: Thu, 09 Jun 2022 13:22:26 +0000
Message-ID: <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
In-Reply-To: <177031@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031/commits/ff0abe086656a50c436335377ffd87e590e2c823
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/pdfrankenstein/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/office/pdfrankenstein/default.nix

diff --git a/pkgs/applications/office/pdfrankenstein/default.nix b/pkgs/applications/office/pdfrankenstein/default.nix
new file mode 100644
index 000000000000..a7cfc43fca17
--- /dev/null
+++ b/pkgs/applications/office/pdfrankenstein/default.nix
@@ -0,0 +1,47 @@
+{ buildGoModule, fetchFromGitHub, lib, pkg-config, makeWrapper, gdk-pixbuf, inkscape, poppler_utils, qpdf, gtk3, glib }:
+
+buildGoModule rec {
+  pname = "pdfrankenstein";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "oxplot";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-1O9eLnOYyY6GgOU6qmstT7ul+h/uIBvRWlzRX6ev5Cc=";
+  };
+
+  vendorSha256 = "sha256-2l22begx1xdCxQLns2jYsDc+F8BrMWIYfFU4Fbp+cO0=";
+
+  ldflags = [ "-s" "-w" ];
+
+  buildInputs = [ gtk3 glib ];
+
+  nativeBuildInputs = [ pkg-config makeWrapper ];
+
+  postInstall = ''
+    install -Dm0644 LICENSE "$out/share/licenses/pdfrankenstein/LICENSE"
+    install -Dm0644 pdfrankenstein.desktop -t "$out/share/applications/"
+    install -Dm0644 icon.svg "$out/share/icons/hicolor/scalable/apps/pdfrankenstein.svg"
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/pdfrankenstein \
+      --set PATH ${lib.makeBinPath [
+        gdk-pixbuf
+        inkscape
+        poppler_utils
+        qpdf
+      ]}
+  '';
+
+
+  meta = with lib; {
+    description = "A capable GUI PDF annotator";
+    longDescription = "GUI tool that intends to fill the gap on Linux where a good capable PDF annotator like Adobe Acrobat does not exist.";
+    homepage = "https://github.com/oxplot/pdfrankenstein";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ tchekda ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce740f6db459..3f72fd4b0ea7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29697,6 +29697,8 @@ with pkgs;
 
   pdfmixtool = libsForQt5.callPackage ../applications/office/pdfmixtool { };
 
+  pdfrankenstein = callPackage ../applications/office/pdfrankenstein { };
+
   pig = callPackage ../applications/networking/cluster/pig { };
 
   pijul = callPackage ../applications/version-management/pijul { };

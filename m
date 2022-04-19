From: "bnhrkn" <github@harkin.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwg-look: init at 0.1.2
Date: Tue, 19 Apr 2022 01:16:10 +0000
Message-ID: <169251.patch.5cc7f9b08064@nixpkgs.nixlore.dev>
In-Reply-To: <169251@nixpkgs.nixlore.dev>
References: <169251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169251/commits/5cc7f9b080649e6efe8271b772020821f4e9b204
X-GitHub-Login: bnhrkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/nwg-look/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/system/nwg-look/default.nix

diff --git a/pkgs/applications/system/nwg-look/default.nix b/pkgs/applications/system/nwg-look/default.nix
new file mode 100644
index 000000000000..41400086f9c0
--- /dev/null
+++ b/pkgs/applications/system/nwg-look/default.nix
@@ -0,0 +1,34 @@
+# users.mutableUsers must be true in configuration.nix or the program will crash when saving settings
+{lib, buildGoModule, fetchFromGitHub, pkg-config, go, gtk3, xcur2png, glib, cairo }:
+
+buildGoModule rec {
+  pname = "nwg-look";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "0zz4bz31r1m3ckmgdpbi0p69sca43c3zpbaa19pxp3lnixcr3542";
+  };
+  nativeBuildInputs = [ pkg-config go ];
+  buildInputs = [ gtk3 xcur2png glib cairo ];
+  vendorSha256 = "sha256-XEgPeJ8zlaadl+yuAOlbzsBECs/c8cjBja+sZkTsg60=";
+  postPatch = ''
+    substituteInPlace ./main.go --replace \
+    /usr/share/${pname}/main.glade $out/share/${pname}/main.glade
+  '';
+
+  postInstall = ''
+    install -D --mode=444 ./stuff/main.glade $out/share/${pname}/main.glade
+    install -D --mode=444 ./stuff/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -D --mode=444 ./stuff/${pname}.svg $out/share/pixmaps/${pname}.svg
+  '';
+
+  meta = with lib; {
+    description = "GTK3 settings editor adapted to work in the sway / wlroots environment";
+    homepage = "https://github.com/nwg-piotr/nwg-look";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ bnhrkn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7717c2bc7fe1..92de742fe816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2185,6 +2185,8 @@ with pkgs;
 
   glances = python3Packages.callPackage ../applications/system/glances { };
 
+  nwg-look = callPackage ../applications/system/nwg-look { };
+
   glasgow = with python3Packages; toPythonApplication glasgow;
 
   gmid = callPackage ../servers/gemini/gmid { };

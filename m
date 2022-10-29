From: "Kevin Kandlbinder" <kevin@kevink.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] map-machine: init at unstable-2022-10-26
Date: Sat, 29 Oct 2022 13:19:35 +0000
Message-ID: <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
In-Reply-To: <198459@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459/commits/61465bcfaf730e255c5da08075de743451393853
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/map-machine/default.nix | 31 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/graphics/map-machine/default.nix

diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
new file mode 100644
index 000000000000..074f448a44fd
--- /dev/null
+++ b/pkgs/tools/graphics/map-machine/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, python3, pkgs }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "map-machine";
+  version = "unstable-2022-10-26";
+
+  src = fetchFromGitHub {
+    owner = "enzet";
+    repo = pname;
+    rev = "dcf3ffa00902d7812dd581c959e97d8d33f3a78d";
+    sha512 = "sha512-VtdsI6ATIWoksLzUQGEVlcIjQ9ADrBQwfmUPPHI/DHRcC8yKKiiiKuSxF5mOphKIyWVCL065iMdnzRCccI8QLg==";
+  };
+
+  doCheck = false; # Checks require moire, which is not available
+
+  buildInputs = with python3.pkgs; [ pytest ];
+
+  propagatedBuildInputs = with python3.pkgs; [ cairosvg colour numpy pillow pycairo pyyaml setuptools shapely svgwrite urllib3 portolan ];
+
+  postFixup = ''
+    patchPythonScript "$out/bin/.map-machine-wrapped"
+  '';
+
+  meta = with lib; {
+    description = "Python renderer for OpenStreetMap with custom icons intended to display as many map features as possible";
+    homepage = "https://github.com/enzet/map-machine";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ kevink ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b113c58f381c..9a8f880c7f29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3398,6 +3398,8 @@ with pkgs;
 
   map-cmd = callPackage ../tools/misc/map {};
 
+  map-machine = callPackage ../tools/graphics/map-machine {};
+
   clash = callPackage ../tools/networking/clash { };
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };

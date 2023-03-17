From: "Sam Nystrom" <sam@samnystrom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haredo: init at 1.0.2
Date: Fri, 17 Mar 2023 00:39:24 +0000
Message-ID: <221575.patch.dd366d960af1@nixpkgs.nixlore.dev>
In-Reply-To: <221575@nixpkgs.nixlore.dev>
References: <221575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221575/commits/dd366d960af1d27192c3445b042f74abb78ad4d3
X-GitHub-Login: samnystrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/haredo/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/haredo/default.nix

diff --git a/pkgs/development/tools/build-managers/haredo/default.nix b/pkgs/development/tools/build-managers/haredo/default.nix
new file mode 100644
index 000000000000..dc75e55d2aa3
--- /dev/null
+++ b/pkgs/development/tools/build-managers/haredo/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenvNoCC, fetchFromSourcehut, hare, scdoc }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "haredo";
+  version = "1.0.2";
+
+  src = fetchFromSourcehut {
+    owner = "~autumnull";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-cCAzDRjJSMxrEIRCFD5z+Dss/KzBXnuGqwbi6Ox9Aq4=";
+  };
+
+  nativeBuildInputs = [ hare scdoc ];
+
+  dontConfigure = true;
+  preBuild = ''
+    export HARECACHE=$(mktemp -d)
+  '';
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://sr.ht/~autumnull/haredo";
+    description = "A simple and unix-idiomatic build automator";
+    license = licenses.wtfpl;
+    maintainers = with maintainers; [ stonks3141 ];
+    inherit (hare.meta) platforms badPlatforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8086a44fe793..b1f3ef334ba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18100,6 +18100,10 @@ with pkgs;
 
   halfempty = callPackage ../development/tools/halfempty {};
 
+  haredo = callPackage ../development/tools/build-managers/haredo {
+    inherit (harePackages) hare;
+  };
+
   hcloud = callPackage ../development/tools/hcloud { };
 
   hclfmt = callPackage ../development/tools/hclfmt { };

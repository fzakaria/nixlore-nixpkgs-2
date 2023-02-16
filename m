From: "Callum Webb" <spikywebb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wofi-wifi-menu: init at 0.18
Date: Thu, 16 Feb 2023 17:43:36 +0000
Message-ID: <216668.patch.80d130db46b7@nixpkgs.nixlore.dev>
In-Reply-To: <216668@nixpkgs.nixlore.dev>
References: <216668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216668/commits/80d130db46b71c4b02a1dbe3f0cd274bf1bdafc9
X-GitHub-Login: calwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../misc/wofi-wifi-menu/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/misc/wofi-wifi-menu/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 00a92b32e2bc..eb16531306f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2334,6 +2334,12 @@
     githubId = 7435854;
     name = "Victor Calvert";
   };
+  calwe = {
+    email = "spikywebb@gmail.com";
+    github = "calwe";
+    githubId = 47675688;
+    name = "Callum Webb";
+  };
   cameronfyfe = {
     email = "cameron.j.fyfe@gmail.com";
     github = "cameronfyfe";
diff --git a/pkgs/applications/misc/wofi-wifi-menu/default.nix b/pkgs/applications/misc/wofi-wifi-menu/default.nix
new file mode 100644
index 000000000000..0ab514297f88
--- /dev/null
+++ b/pkgs/applications/misc/wofi-wifi-menu/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib, fetchFromGitHub, makeWrapper, wofi, networkmanager, bc, wirelesstools }:
+
+stdenv.mkDerivation rec {
+  pname = "wofi-wifi-menu";
+  version = "0.18";
+
+  src = fetchFromGitHub {
+    owner = "fourstepper";
+    repo = pname;
+    rev = "cb8da9cfd7e10d48ec831410c55104a4857251d3";
+    sha256 = "jp6PKqRrUy9ACwbvLNs3Y7x1P5Ok6rwu8QETsSBGqJE=";
+  };
+
+  buildInputs = [
+    bc
+    networkmanager
+    wirelesstools
+    wofi
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv wofi-wifi-menu.sh $out/bin/wofi-wifi-menu
+    wrapProgram $out/bin/wofi-wifi-menu \
+      --prefix PATH : ${lib.makeBinPath buildInputs}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A fork of rofi-wifi-menu for wofi";
+    homepage = "https://github.com/fourstepper/wofi-wifi-menu";
+    maintainers = [ maintainers.calwe ];
+    license = licenses.unfree;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aca6ca3afb46..ad9a8bd0b5f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33989,6 +33989,8 @@ with pkgs;
 
   wofi-emoji = callPackage ../applications/misc/wofi-emoji { };
 
+  wofi-wifi-menu = callPackage ../applications/misc/wofi-wifi-menu { };
+
   cl-wordle = callPackage ../games/cl-wordle { };
 
   wordbook = callPackage ../applications/misc/wordbook { };

From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gamehub: init at 0.16.0-1 [WIP]
Date: Wed, 07 Oct 2020 14:03:51 +0000
Message-ID: <99957.patch.8c94481c7076@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/8c94481c707603e7fb0c9f4621a610488b55e476
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix  | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/games/gamehub/default.nix

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
new file mode 100644
index 000000000000..0abcf97af811
--- /dev/null
+++ b/pkgs/games/gamehub/default.nix
@@ -0,0 +1,22 @@
+{ stdenv ,fetchFromGitHub ,
+  meson ,ninja ,vala ,pkg-config ,desktop-file-utils ,
+  glib ,gtk3 ,libgee ,libsoup ,json-glib ,sqlite ,webkitgtk ,libmanette ,libXtst
+}:
+stdenv.mkDerivation rec {
+  pname = "GameHub";
+  version = "0.16.0-1";
+  src = fetchFromGitHub {
+    owner = "tkashkin";
+    repo = pname;
+    rev = "${version}-master";
+    sha256 = "sha256-QcpqGydNkmAPrPxp/52+D6MS1I7k+CKHxr3/tpCukP8=";
+  };
+  nativeBuildInputs = [
+    meson ninja vala pkg-config desktop-file-utils
+
+  ];
+  propagatedBuildInputs = [
+    glib gtk3 libgee libsoup
+    json-glib sqlite webkitgtk libmanette libXtst
+  ];
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c38af6eced2d..9b41127b171f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18007,6 +18007,8 @@ in
   };
 
   fusionInventory = callPackage ../servers/monitoring/fusion-inventory { };
+  
+  gamehub = callPackage ../games/gamehub { };
 
   gatling = callPackage ../servers/http/gatling { };
 

From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlopm: init at 0.1.0
Date: Mon, 30 May 2022 12:22:11 +0000
Message-ID: <175473.patch.b3dfa02d0016@nixpkgs.nixlore.dev>
In-Reply-To: <175473@nixpkgs.nixlore.dev>
References: <175473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175473/commits/b3dfa02d0016c351d4bd262e4652892a01b094bf
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wlopm/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/wayland/wlopm/default.nix

diff --git a/pkgs/tools/wayland/wlopm/default.nix b/pkgs/tools/wayland/wlopm/default.nix
new file mode 100644
index 000000000000..5e08e5b53a83
--- /dev/null
+++ b/pkgs/tools/wayland/wlopm/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromSourcehut, wayland, wayland-scanner }:
+
+stdenv.mkDerivation rec {
+  pname = "wlopm";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~leon_plickat";
+    repo = "wlopm";
+    rev = "v${version}";
+    sha256 = "sha256-kcUJVB5jP2qZ1YgJDEBsyn5AgwhRxQmzOrk0gKj1MeM=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ wayland-scanner ];
+  buildInputs = [ wayland ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Simple client implementing zwlr-output-power-management-v1";
+    homepage = "https://git.sr.ht/~leon_plickat/wlopm";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ arjan-s ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df7aaa7ff1fb..51303d1fce18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3329,6 +3329,8 @@ with pkgs;
 
   wlogout = callPackage ../tools/wayland/wlogout { };
 
+  wlopm = callPackage ../tools/wayland/wlopm { };
+
   wlr-randr = callPackage ../tools/wayland/wlr-randr { };
 
   wlrctl = callPackage ../tools/wayland/wlrctl { };

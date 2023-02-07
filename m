From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP stacktile-zig
Date: Tue, 07 Feb 2023 16:36:00 +0000
Message-ID: <215151.patch.2be09af41f99@nixpkgs.nixlore.dev>
In-Reply-To: <215151@nixpkgs.nixlore.dev>
References: <215151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215151/commits/2be09af41f997a56be7524e0f1850497a467ac1a
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stacktile/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/stacktile/default.nix

diff --git a/pkgs/applications/misc/stacktile/default.nix b/pkgs/applications/misc/stacktile/default.nix
new file mode 100644
index 000000000000..2c38ce3f40ab
--- /dev/null
+++ b/pkgs/applications/misc/stacktile/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, zig
+, wayland
+, wayland-protocols
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stacktile";
+  version = "1.0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~leon_plickat";
+    repo = pname;
+    fetchSubmodules = true;
+    # rev = "v${version}";
+    rev = "62f06ac9e436a574c7193d03bf90bb3055de828c";
+    sha256 = "sha256-Cv62ZoQk1N32L4UIs7YTNa7tDTTOWfSRPHqQxndDw7U=";
+  };
+
+  nativeBuildInputs = [ pkg-config zig wayland ];
+  buildInputs = [ wayland-protocols ];
+
+  dontConfigure = true;
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    zig build -Drelease-safe -Dcpu=baseline -Dman-pages --prefix $out install
+    runHook postInstall
+  '';
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://sr.ht/~leon_plickat/stacktile";
+    description = "A layout generator for river Wayland compositor";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ edrex ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 170a9195d1f1..91a9169a8c1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5506,6 +5506,8 @@ with pkgs;
 
   ssmsh = callPackage ../tools/admin/ssmsh { };
 
+  stacktile = callPackage ../applications/misc/stacktile { };
+
   stacs = callPackage ../tools/security/stacs { };
 
   stagit = callPackage ../development/tools/stagit { };

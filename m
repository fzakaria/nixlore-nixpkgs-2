From: "Yoav Lavi" <yoav@yoavlavi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commit-mono: init at 1.132
Date: Sat, 29 Jul 2023 17:26:46 +0000
Message-ID: <246078.patch.d69217d9dc1e@nixpkgs.nixlore.dev>
In-Reply-To: <246078@nixpkgs.nixlore.dev>
References: <246078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246078/commits/d69217d9dc1e6ac8072615bf401ab0d58fced6bf
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes

Update pkgs/data/fonts/commit-mono/default.nix

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>

Update pkgs/data/fonts/commit-mono/default.nix

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>

Update pkgs/data/fonts/commit-mono/default.nix

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>

fix for squash
---
 pkgs/data/fonts/commit-mono/default.nix | 34 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/data/fonts/commit-mono/default.nix

diff --git a/pkgs/data/fonts/commit-mono/default.nix b/pkgs/data/fonts/commit-mono/default.nix
new file mode 100644
index 000000000000..87d5f9dab25f
--- /dev/null
+++ b/pkgs/data/fonts/commit-mono/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "commit-mono";
+  version = "1.132";
+
+  src = fetchzip {
+    url = "https://github.com/eigilnikolajsen/commit-mono/releases/download/${version}/CommitMono-${version}.zip";
+    sha256 = "sha256-a9zxzjfOFmqemSIb4Tav0l7YtKvbyizDy+1dwPuZ4d4=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontPatch = true;
+  dontBuild = true;
+  dontFixup = true;
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t $out/share/fonts/opentype/ *.otf
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An anonymous and neutral programming typeface focused on creating a better reading experience";
+    homepage = "https://commitmono.com/";
+    license = licenses.ofl;
+    maintainers = [ maintainers.yoavlavi ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2b7de49d502..3e8adaefd5e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28875,6 +28875,8 @@ with pkgs;
 
   combinatorial_designs = callPackage ../data/misc/combinatorial_designs { };
 
+  commit-mono = callPackage ../data/fonts/commit-mono { };
+
   conway_polynomials = callPackage ../data/misc/conway_polynomials { };
 
   cooper-hewitt = callPackage ../data/fonts/cooper-hewitt { };

From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] popl: init at 1.3.0
Date: Thu, 08 Sep 2022 21:30:16 +0000
Message-ID: <190391.patch.417bb4e582ae@nixpkgs.nixlore.dev>
In-Reply-To: <190391@nixpkgs.nixlore.dev>
References: <190391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190391/commits/417bb4e582aebb772ef160f5e55af0af1d246d1e
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/popl/default.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/libraries/popl/default.nix

diff --git a/pkgs/development/libraries/popl/default.nix b/pkgs/development/libraries/popl/default.nix
new file mode 100644
index 000000000000..b72b97172e37
--- /dev/null
+++ b/pkgs/development/libraries/popl/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "popl";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "badaix";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-AkqFRPK0tVdalL+iyMou0LIUkPkFnYYdSqwEbFbgzqI=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src/include/popl.hpp $out/include/popl.hpp
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Header-only C++ program options parser library";
+    homepage = "https://github.com/badaix/popl";
+    changelog = "https://github.com/badaix/popl/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ azahi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 948d53623248..b3bda6b9cc91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1906,6 +1906,8 @@ with pkgs;
 
   pikchr = callPackage ../tools/graphics/pikchr { };
 
+  popl = callPackage ../development/libraries/popl { };
+
   popsicle = callPackage ../tools/misc/popsicle { };
 
   terminal-colors = callPackage ../applications/misc/terminal-colors { };

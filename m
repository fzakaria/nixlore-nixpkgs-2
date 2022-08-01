From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juliaup: init at 1.6.12
Date: Mon, 01 Aug 2022 16:04:09 +0000
Message-ID: <184592.patch.63f61f1fc948@nixpkgs.nixlore.dev>
In-Reply-To: <184592@nixpkgs.nixlore.dev>
References: <184592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184592/commits/63f61f1fc9486683a2d43baf209fa9bac8aa1285
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/juliaup/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/juliaup/default.nix

diff --git a/pkgs/development/tools/juliaup/default.nix b/pkgs/development/tools/juliaup/default.nix
new file mode 100644
index 000000000000..8f7f76609490
--- /dev/null
+++ b/pkgs/development/tools/juliaup/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "juliaup";
+  version = "1.6.12";
+
+  src = fetchFromGitHub {
+    owner = "JuliaLang";
+    repo = "juliaup";
+    rev = "v${version}";
+    sha256 = "sha256-nOhOLB79Cz+78sgK7c6pIpwMXfeWSoB+9MmNvfrtGsw=";
+  };
+
+  cargoSha256 = "sha256-u2yWr4CEq62nK2Bfdwj/zON2xMGdvN87Dz5HklDOfZw=";
+  verifyCargoDeps = true;
+
+  buildFeatures = [ "selfupdate" ];
+  
+  # Needs internet
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Julia installer and version multiplexer";
+    homepage = "https://github.com/JuliaLang/juliaup";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce94bb7392ea..d9c02907b57a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13714,8 +13714,11 @@ with pkgs;
 
   julia-lts-bin = julia_16-bin;
   julia-stable-bin = julia_17-bin;
+
   julia-bin = julia-stable-bin;
 
+  juliaup = callPackage ../development/tools/juliaup { };
+
   jwasm =  callPackage ../development/compilers/jwasm { };
 
   knightos-genkfs = callPackage ../development/tools/knightos/genkfs { };

From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] feat: nixpacks package
Date: Sat, 02 Jul 2022 17:47:06 +0000
Message-ID: <179932.patch.47d61a517f5e@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/47d61a517f5ea71636bcf51987d43f75a739b0f4
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nixpacks/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/virtualization/nixpacks/default.nix

diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
new file mode 100644
index 000000000000..5d1f93c77c94
--- /dev/null
+++ b/pkgs/applications/virtualization/nixpacks/default.nix
@@ -0,0 +1,28 @@
+{ lib, rustPlatform, fetchFromGitHub, clippy }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixpacks";
+  version = "v0.1.7";
+  doCheck = true;
+  cargoSha256 = "lEoCROgmRqcueQby4vR5GJOrQxCrjF3bBNeHsPmrAUk=";
+  nativeBuildInputs = [ clippy ];
+  src = fetchFromGitHub {
+    owner = "railwayapp";
+    repo = pname;
+    rev = version;
+    sha256 = "";
+  };
+  # skip `cargo test` due tests FHS dependency
+  checkPhase = ''
+    runHook preCheck
+    cargo check
+    cargo clippy
+    runHook postCheck
+  '';
+  meta = with lib; {
+    description = "App source + Nix packages + Docker = Image Resources";
+    homepage = "https://github.com/railwayapp/nixpacks";
+    license = licenses.mit;
+    maintainers = [ maintainers.zoedsoupe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cc927d65304..e328ed1c02d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7821,6 +7821,8 @@ with pkgs;
 
   netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
 
+  nixpacks = callPackge ../applications/virtualization/nixpacks { };
+
   nkeys = callPackage ../tools/system/nkeys { };
 
   nyxt = callPackage ../applications/networking/browsers/nyxt { };

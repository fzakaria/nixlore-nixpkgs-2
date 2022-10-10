From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collision: init at 3.4.0
Date: Mon, 10 Oct 2022 18:39:23 +0000
Message-ID: <195395.patch.f5cf6cd496a3@nixpkgs.nixlore.dev>
In-Reply-To: <195395@nixpkgs.nixlore.dev>
References: <195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195395/commits/f5cf6cd496a34c2ad5d70464633a241bf8dea850
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/collision/default.nix | 69 +++++++++++++++++++++++
 pkgs/tools/security/collision/shards.nix  | 32 +++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/tools/security/collision/default.nix
 create mode 100644 pkgs/tools/security/collision/shards.nix

diff --git a/pkgs/tools/security/collision/default.nix b/pkgs/tools/security/collision/default.nix
new file mode 100644
index 000000000000..eca676d8b00b
--- /dev/null
+++ b/pkgs/tools/security/collision/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, fetchFromGitHub
+, crystal
+, gtk4
+, libadwaita
+, openssl
+, wrapGAppsHook4
+, pkg-config
+, gobject-introspection
+, gettext
+, runCommand
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "collision";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "GeopJr";
+    repo = "Collision";
+    rev = "v${version}";
+    hash = "sha256-2yg5VmWf6lPHEzPvTCca9LGiLuzJPZ0pZHucHLsliiE=";
+  };
+
+  shardsFile = ./shards.nix;
+
+  crystalBinaries.collision.src = "src/collision.cr";
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    pkg-config
+    gobject-introspection
+    gettext
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    openssl
+  ];
+
+  preBuild = ''
+    substituteInPlace Makefile --replace 'PREFIX ?= /usr' "PREFIX ?= $out"
+    make bindings
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    make gressource
+    make metainfo
+    make desktop
+    make install_nautilus_extension
+    make install
+
+    runHook postInstall
+  '';
+
+  passthru.test.crystal-spec = runCommand "${pname}-test" {} ''
+    make test
+  '';
+
+  meta = with lib; {
+    description = "A GUI tool to generate, compare and verify MD5, SHA-1, SHA-256 & SHA-512 hashes";
+    homepage = "https://github.com/GeopJr/Collision";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/tools/security/collision/shards.nix b/pkgs/tools/security/collision/shards.nix
new file mode 100644
index 000000000000..ea761f1ea8fa
--- /dev/null
+++ b/pkgs/tools/security/collision/shards.nix
@@ -0,0 +1,32 @@
+{
+  gettext = {
+    url = "https://github.com/geopjr/gettext.cr.git";
+    rev = "v1.0.0";
+    sha256 = "1y27m4170rr4532j56grzhwbz8hj6z7j3zfkd0jnfwnsxclks1kc";
+  };
+  gi-crystal = {
+    url = "https://github.com/hugopl/gi-crystal.git";
+    rev = "v0.14.0";
+    sha256 = "1d63g6bmfqg1xq5199lfjypgbz841jpzzmmd0dc27q88jaqsiaqq";
+  };
+  gtk4 = {
+    url = "https://github.com/hugopl/gtk4.cr.git";
+    rev = "v0.12.0";
+    sha256 = "1y9b839w4880yfy7bhixp9qkc4k19016j91311bzjxgadx2m1y8l";
+  };
+  libadwaita = {
+    url = "https://github.com/geopjr/libadwaita.cr.git";
+    rev = "72f2e42c7dafbf7a427fb24db5dce4e66199d680";
+    sha256 = "01jm4yvyyj891n3hcsdi6kplwdx0m62vfbm5l51chd1gi6cll8x4";
+  };
+  non-blocking-spawn = {
+    url = "https://github.com/geopjr/non-blocking-spawn.git";
+    rev = "v1.0.5";
+    sha256 = "139gr87zlw0k9kf6pf9k2d88aa9x3kcnfg34qpbqrwsrck7708za";
+  };
+  version_from_shard = {
+    url = "https://github.com/hugopl/version_from_shard.git";
+    rev = "v1.2.5";
+    sha256 = "0xizj0q4rd541rwjbx04cjifc2gfx4l5v6q2y7gmd0ndjmkgb8ik";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c4edafb0e0b..a65c182e35f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1998,6 +1998,8 @@ with pkgs;
 
   collapseos-cvm = callPackage ../applications/emulators/collapseos-cvm { };
 
+  collision = callPackage ../tools/security/collision { };
+
   craftos-pc = callPackage ../applications/emulators/craftos-pc { };
 
   darcnes = callPackage ../applications/emulators/darcnes { };

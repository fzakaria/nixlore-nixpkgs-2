From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autokernel: init at 2.0.1
Date: Sat, 24 Jun 2023 13:59:59 +0000
Message-ID: <239593.patch.c6e71fbea884@nixpkgs.nixlore.dev>
In-Reply-To: <239593@nixpkgs.nixlore.dev>
References: <239593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239593/commits/c6e71fbea88498b0639d4bb9874941f9ffc29902
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/autokernel/default.nix | 38 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/admin/autokernel/default.nix

diff --git a/pkgs/tools/admin/autokernel/default.nix b/pkgs/tools/admin/autokernel/default.nix
new file mode 100644
index 000000000000..dd78782036de
--- /dev/null
+++ b/pkgs/tools/admin/autokernel/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, sqlite
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "autokernel";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "oddlama";
+    repo = "autokernel";
+    rev = "v${version}";
+    hash = "sha256-upiENXRYVSZMPLcb9DeUx0FR97rMbW/sEAlYKi9dvI4=";
+  };
+
+  cargoHash = "sha256-yE9vIcy4OJrGyQPWnUAIyliiVsNews/CZfxwTmudXyU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A tool for managing your kernel configuration that guarantees semantic correctness";
+    homepage = "https://github.com/oddlama/autokernel";
+    changelog = "https://github.com/oddlama/autokernel/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oddlama janik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b87dde10d79c..72ca33f5f558 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29659,6 +29659,8 @@ with pkgs;
 
   autokey = callPackage ../applications/office/autokey { };
 
+  autokernel = callPackage ../tools/admin/autokernel { };
+
   autotalent = callPackage ../applications/audio/autotalent { };
 
   autotrace = callPackage ../applications/graphics/autotrace { };

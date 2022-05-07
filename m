From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] pegtl: init at 3.2.5
Date: Sat, 07 May 2022 09:39:10 +0000
Message-ID: <171934.patch.4f1b130166c3@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/4f1b130166c3bf57c64efafaa6608c51bfcb73a7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pegtl/default.nix | 31 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/pegtl/default.nix

diff --git a/pkgs/development/libraries/pegtl/default.nix b/pkgs/development/libraries/pegtl/default.nix
new file mode 100644
index 000000000000..4b5429cc79f6
--- /dev/null
+++ b/pkgs/development/libraries/pegtl/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "PEGTL";
+  version = "3.2.5";
+
+  src = fetchFromGitHub {
+    owner = "taocpp";
+    repo = "PEGTL";
+    rev = version;
+    sha256 = "6BfWN8IsfAJxlhkFs8yCK0o2OfLI/acGXY+349MY9CY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Parsing Expression Grammar Template Library";
+    homepage = "https://github.com/taocpp/PEGTL";
+    license = licenses.boost;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48f32d893f1c..567718f56957 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20054,6 +20054,8 @@ with pkgs;
 
   pe-parse = callPackage ../development/libraries/pe-parse { };
 
+  pegtl = callPackage ../development/libraries/pegtl { };
+
   inherit (callPackage ../development/libraries/physfs {
     inherit (darwin.apple_sdk.frameworks) Foundation Carbon;
   })

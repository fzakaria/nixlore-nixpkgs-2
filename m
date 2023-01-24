From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llhttp: init at 8.1.0
Date: Tue, 24 Jan 2023 03:20:04 +0000
Message-ID: <212359.patch.9f022508858b@nixpkgs.nixlore.dev>
In-Reply-To: <212359@nixpkgs.nixlore.dev>
References: <212359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212359/commits/9f022508858b8b113e03b491f632ae73650c88fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/llhttp/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/llhttp/default.nix

diff --git a/pkgs/development/libraries/llhttp/default.nix b/pkgs/development/libraries/llhttp/default.nix
new file mode 100644
index 000000000000..1366649a035c
--- /dev/null
+++ b/pkgs/development/libraries/llhttp/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, nodejs
+}:
+
+stdenv.mkDerivation rec {
+  pname = "llhttp";
+  version = "8.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nodejs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-7qBr7R4sU0AjPXqSdeQ5dq+HbXWt+gihvHfF5eXAA7M=";
+  };
+
+  nativeBuildInputs = [ cmake nodejs ];
+
+  cmakeFlags = [
+    "-S ../release"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  postPatch = ''
+    export HOME=$(mktemp -d)
+    npm install
+    make release RELEASE=${version}
+  '';
+
+  meta = with lib; {
+    description = "Port of http_parser to llparse";
+    homepage = "https://llhttp.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 033c5dc4c81d..bc143ae577dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21829,6 +21829,8 @@ with pkgs;
 
   live555 = callPackage ../development/libraries/live555 { };
 
+  llhttp = callPackage ../development/libraries/llhttp { };
+
   log4cpp = callPackage ../development/libraries/log4cpp { };
 
   log4cxx = callPackage ../development/libraries/log4cxx { };

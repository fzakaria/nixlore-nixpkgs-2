From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotherside: init at 0.9.0
Date: Sat, 01 Oct 2022 20:53:11 +0000
Message-ID: <193979.patch.2c755a669cc7@nixpkgs.nixlore.dev>
In-Reply-To: <193979@nixpkgs.nixlore.dev>
References: <193979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193979/commits/2c755a669cc7014cbffa2a47cfce88cb0d044f0e
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 .../libraries/dotherside/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100755 pkgs/development/libraries/dotherside/default.nix

diff --git a/pkgs/development/libraries/dotherside/default.nix b/pkgs/development/libraries/dotherside/default.nix
new file mode 100755
index 000000000000..90f3a5aad567
--- /dev/null
+++ b/pkgs/development/libraries/dotherside/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, fetchFromGitHub, cmake, qtbase, qtquickcontrols2, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "dotherside";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "filcuc";
+    repo = "dotherside";
+    rev = "v${version}";
+    hash = "sha256-o6RMjJz9vtfCsm+F9UYIiYPEaQn+6EU5jOTLhNHCwo4=";
+  };
+
+  buildInputs = [ qtbase qtquickcontrols2 ];
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
+  meta = with lib; {
+    description = "A C language library for creating bindings for the Qt QML language";
+    homepage = "https://filcuc.github.io/dotherside";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c460de1f2d2c..b395b95f4778 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -892,6 +892,8 @@ with pkgs;
 
   dotfiles = callPackage ../applications/misc/dotfiles { };
 
+  dotherside = libsForQt5.callPackage ../development/libraries/dotherside { };
+
   # Dotnet
 
   csharp-ls = callPackage ../development/tools/language-servers/csharp-ls { };

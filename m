From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libnymphcast: init at 0.1-beta0
Date: Sun, 02 Jan 2022 19:52:17 +0000
Message-ID: <153249.patch.e941e3cd3ce2@nixpkgs.nixlore.dev>
In-Reply-To: <153249@nixpkgs.nixlore.dev>
References: <153249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153249/commits/e941e3cd3ce2502d9029730482e80862f531575e
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libnymphcast/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/libnymphcast/default.nix

diff --git a/pkgs/development/libraries/libnymphcast/default.nix b/pkgs/development/libraries/libnymphcast/default.nix
new file mode 100644
index 000000000000..fad98e95c8a3
--- /dev/null
+++ b/pkgs/development/libraries/libnymphcast/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub, nymphrpc, poco }:
+
+stdenv.mkDerivation rec {
+  pname = "libnymphcast";
+  version = "0.1-beta0";
+
+  src = fetchFromGitHub {
+    owner = "MayaPosch";
+    repo = "libnymphcast";
+    rev = "v${version}";
+    sha256 = "sha256-+3V5ujwamh9SQSBY+P1WHldatsbGzqBwJ6xY6ZN4FJc=";
+  };
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  buildInputs = [ nymphrpc poco ];
+
+  meta = with lib; {
+    description = "A library containing the core functionality for a NymphCast client";
+    homepage = "https://github.com/MayaPosch/libnymphcast";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ aanderse ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dca40c69e248..4a3ca7e764da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26860,6 +26860,8 @@ with pkgs;
 
   liblinphone = callPackage ../development/libraries/liblinphone { };
 
+  libnymphcast = callPackage ../development/libraries/libnymphcast { };
+
   links2 = callPackage ../applications/networking/browsers/links2 { };
 
   linphone = libsForQt5.callPackage ../applications/networking/instant-messengers/linphone { };

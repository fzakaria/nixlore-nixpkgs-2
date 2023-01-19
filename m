From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ps-printer-app: init at unstable-2022-12-08
Date: Thu, 19 Jan 2023 17:17:50 +0000
Message-ID: <211615.patch.06e4198d996e@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/06e4198d996e8120ddea0ce67ae3656f09bcf75f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../printing/ps-printer-app/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/printing/ps-printer-app/default.nix

diff --git a/pkgs/applications/printing/ps-printer-app/default.nix b/pkgs/applications/printing/ps-printer-app/default.nix
new file mode 100644
index 000000000000..5277d84c9017
--- /dev/null
+++ b/pkgs/applications/printing/ps-printer-app/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, callPackage
+, cups
+, libcupsfilters
+, libppd
+, pappl-retrofit
+, pkg-config
+, pappl
+, systemd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ps-printer-app";
+  version = "unstable-2022-12-08";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "ps-printer-app";
+    rev = "4a54b0fca81209820a2e6cd9de21d36d9af5b8d9";
+    hash = "sha256-WYie9oXWWJJnV2hgG5+76iWYOfDnIRjYE6uYdRQMGYg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    cups
+    pappl
+    pappl-retrofit
+    libppd
+    libcupsfilters
+    systemd
+  ];
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "localstatedir=state"
+    "unitdir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  meta = with lib; {
+    description = "PostScript Printer Application";
+    homepage = "https://github.com/OpenPrinting/ps-printer-app";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c7c3073f983..5fc572a2f765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30224,6 +30224,8 @@ with pkgs;
 
   popura = callPackage ../tools/networking/popura {};
 
+  ps-printer-app = callPackage ../applications/printing/ps-printer-app { };
+
   pureref = callPackage ../applications/graphics/pureref { };
 
   shepherd = nodePackages."@nerdwallet/shepherd";

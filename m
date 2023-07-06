From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-link: init at latest commit
Date: Thu, 06 Jul 2023 06:48:15 +0000
Message-ID: <241830.patch.6825659b794c@nixpkgs.nixlore.dev>
In-Reply-To: <241830@nixpkgs.nixlore.dev>
References: <241830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241830/commits/6825659b794c86f861a411d22098bbada9a9e93a
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/jack-link/default.nix | 39 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/audio/jack-link/default.nix

diff --git a/pkgs/tools/audio/jack-link/default.nix b/pkgs/tools/audio/jack-link/default.nix
new file mode 100644
index 000000000000..cdba7466f370
--- /dev/null
+++ b/pkgs/tools/audio/jack-link/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, unstableGitUpdater
+, pkg-config
+, libjack2
+}:
+
+stdenv.mkDerivation {
+  pname = "jack-link";
+  version = "unstable-2023-05-31";
+
+  src = fetchFromGitHub {
+    owner = "rncbc";
+    repo = "jack_link";
+    rev = "b97b349033075d8d4e681c252d1e7c59108d45c0";
+    sha256 = "sha256-Jdahbv/VfGdOPRttBEoFxglzsqSCrv3fO8CY82WcugY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libjack2
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rncbc/jack_link";
+    description = "jack_link bridges JACK transport with Ableton Link.";
+    license = licenses.gpl2Plus;
+    mainProgram = "jack_link";
+    maintainers = with maintainers; [ PowerUser64 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3bd3a426429..5ed44dbd869f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32259,6 +32259,8 @@ with pkgs;
   jackmix = libsForQt5.callPackage ../applications/audio/jackmix { };
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
+  jack-link = callPackage ../tools/audio/jack-link { };
+
   jaeles = callPackage ../tools/security/jaeles { };
 
   jalv = callPackage ../applications/audio/jalv { };

From: "Matthias Totschnig" <matthias@totschnig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psst: init at 2021-09-16
Date: Fri, 20 Aug 2021 06:04:28 +0000
Message-ID: <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921/commits/5fbe2575c938515ca1ec974877fcbf400b5dbd80
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/default.nix | 30 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/audio/psst/default.nix

diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
new file mode 100644
index 000000000000..511a7387a61d
--- /dev/null
+++ b/pkgs/applications/audio/psst/default.nix
@@ -0,0 +1,30 @@
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, gtk3, glib,
+gdk-pixbuf, cairo , pango, dbus, stdenv, darwin ? null }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "psst";
+  version = "unstable-2021-08-19";
+
+  src = fetchFromGitHub {
+    owner = "jpochyla";
+    repo = pname;
+    rev = "724aa251407dfa93b8ede8e879fd5ca35de1ddd2";
+    sha256 = "08m6h2gkgnpmfpw93zb6rhrvbw5rhq0mgpcfzingdvsqw531r13w";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk3 glib gdk-pixbuf cairo pango dbus ]
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    AppKit CoreFoundation CoreGraphics CoreText CoreVideo
+    Foundation MediaPlayer QuartzCore Security ]);
+
+  cargoSha256 = "19xfpmlfpq6ba0i4pissxlngdqg5ydnpa7izg8hky2ryyf48kvf7";
+
+  meta = with lib; {
+    description = "Fast and multi-platform Spotify client with native GUI";
+    homepage = "https://github.com/jpochyla/psst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 321f463449ff..ea68794f36f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3290,6 +3290,8 @@ with pkgs;
 
   psstop = callPackage ../tools/system/psstop { };
 
+  psst = callPackage ../applications/audio/psst { };
+
   precice = callPackage ../development/libraries/precice { };
 
   pueue = callPackage ../applications/misc/pueue {

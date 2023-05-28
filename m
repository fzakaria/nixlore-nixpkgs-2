From: "Scott Teague" <stteague505@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flamp: init at 2.2.07
Date: Sun, 28 May 2023 12:47:58 +0000
Message-ID: <234613.patch.43d042cea24c@nixpkgs.nixlore.dev>
In-Reply-To: <234613@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613/commits/43d042cea24ca2452b02eb9b2d5c48fe69078f7b
X-GitHub-Login: stteague
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix to remove whitespace

Update pkgs/applications/radio/flamp/default.nix

Use variable as suggested by Natsukium

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/applications/radio/flamp/default.nix

Change "sha256" to "hash" as suggested by Natsukium

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/applications/radio/flamp/default.nix

Fix code style to comply with standards as suggested by Natsukium

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/applications/radio/flamp/default.nix

Fix code style  as suggested by Natsukium

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/applications/radio/flamp/default.nix

Get rid of accidental bloat I had made. As suggested by Natsukium

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

remove another space

Use finalAttrs pattern as suggested by drupol

Get rid of unneeded buildInputs
---
 pkgs/applications/radio/flamp/default.nix | 41 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/radio/flamp/default.nix

diff --git a/pkgs/applications/radio/flamp/default.nix b/pkgs/applications/radio/flamp/default.nix
new file mode 100644
index 000000000000..8eb813af97bf
--- /dev/null
+++ b/pkgs/applications/radio/flamp/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchgit
+, autoreconfHook
+, pkg-config
+, fltk13
+, libsndfile
+, gettext
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flamp";
+  version = "2.2.07";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/fldigi/flamp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BnKL1iwaw1iJC5qcGCvdMr461n0BSYxk61dbAnhpz2c=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    fltk13
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Digital modem program";
+    homepage = "https://sourceforge.net/projects/fldigi/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ stteague ];
+    platforms = platforms.unix;
+    broken = stdenv.system == "x86_64-darwin";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61492a01037a..2398e0d7703e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30467,6 +30467,8 @@ with pkgs;
 
   flacon = libsForQt5.callPackage ../applications/audio/flacon { };
 
+  flamp = callPackage ../applications/radio/flamp { };
+
   flexget = callPackage ../applications/networking/flexget { };
 
   fldigi = callPackage ../applications/radio/fldigi {

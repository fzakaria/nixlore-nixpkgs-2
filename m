From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeshift: init at 21.09.1
Date: Tue, 28 Sep 2021 10:24:59 +0000
Message-ID: <139738.patch.aa2be3dd4f9e@nixpkgs.nixlore.dev>
In-Reply-To: <139738@nixpkgs.nixlore.dev>
References: <139738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139738/commits/aa2be3dd4f9edb8358a63458a9f24d34b3540397
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/timeshift/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/backup/timeshift/default.nix

diff --git a/pkgs/tools/backup/timeshift/default.nix b/pkgs/tools/backup/timeshift/default.nix
new file mode 100644
index 000000000000..06ce681e9ca0
--- /dev/null
+++ b/pkgs/tools/backup/timeshift/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, util-linux, libgee, libsoup, json-glib, desktop-file-utils, vte, rsync, vala, dpkg, diffutils, coreutils, which, pkg-config, psmisc}:
+
+stdenv.mkDerivation rec {
+  pname = "timeshift";
+  version = "21.09.1";
+
+  src = fetchFromGitHub {
+    owner = "teejee2008";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1z55dw3sd2cil9akms3m7wd70pijys5cgj39hsrkcrzz1ql9pcn7";
+  };
+
+  postPatch = ''
+    substituteInPlace src/makefile --replace "prefix=/usr" "prefix=$out"
+    substituteInPlace src/makefile --replace "sysconfdir=/etc" "sysconfdir=$out/etc"
+    substituteInPlace src/Core/Main.vala --replace "/sbin/blkid" "${util-linux}/bin/blkid"
+    substituteInPlace src/Core/Main.vala --replace "fuser" "${psmisc}/bin/fuser"
+  '';
+
+  buildInputs = [ libgee libsoup json-glib desktop-file-utils vte rsync ];
+  nativeBuildInputs = [ vala dpkg diffutils coreutils which pkg-config ];
+  propagatedBuildInputs = [ psmisc rsync which ];
+
+  meta = with lib; {
+    description = "System snapshot tool for Linux.";
+    homepage    = "https://github.com/teejee2008/timeshift";
+    license     = with licenses; [ lgpl3Only ];
+    maintainers = with maintainers; [  ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dc47710afec..a15a105b01d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27748,6 +27748,8 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
+  timeshift  = callPackage ../tools/backup/timeshift { };
+
   timewarrior = callPackage ../applications/misc/timewarrior { };
 
   timew-sync-server = callPackage ../applications/misc/timew-sync-server { };

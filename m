From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] edac-utils: use correct system directories
Date: Sun, 28 May 2023 11:17:13 +0000
Message-ID: <234603.patch.a2c17aa5d1fd@nixpkgs.nixlore.dev>
In-Reply-To: <234603@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603/commits/a2c17aa5d1fd5929e91dc45978a9830dce32e15a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/edac-utils/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/edac-utils/default.nix b/pkgs/os-specific/linux/edac-utils/default.nix
index a30d21fefd80..da449154cabf 100644
--- a/pkgs/os-specific/linux/edac-utils/default.nix
+++ b/pkgs/os-specific/linux/edac-utils/default.nix
@@ -25,21 +25,20 @@ stdenv.mkDerivation {
       --replace-fail '"$sysconfdir/edac/mainboard"' '"/etc/edac/mainboard"'
   '';
 
+  # NB edac-utils needs Perl for configure script, but also edac-ctl program is
+  # a Perl script. Perl from buildInputs is used by patchShebangsAuto in
+  # fixupPhase to update the hash bang line.
+  strictDeps = true;
   nativeBuildInputs = [ perl ];
   buildInputs = [ perl sysfsutils ];
 
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ];
-
   installFlags = [
-    "sysconfdir=\${out}/etc"
+    "sbindir=${placeholder "out"}/bin"
   ];
 
   # SysV init script is not relevant.
-  postFixup = ''
-    rm -r $out/etc/init.d
+  postInstall = ''
+    rm -r "$out"/etc/init.d
   '';
 
   meta = with lib; {

From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jack2: Build doxygen docs for devdoc output
Date: Wed, 26 Jul 2023 06:07:41 +0000
Message-ID: <245492.patch.bc906c444090@nixpkgs.nixlore.dev>
In-Reply-To: <245492@nixpkgs.nixlore.dev>
References: <245492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245492/commits/bc906c4440907a77fd6bc4f5f711d2ca4a338f38
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 73ea43cbed75..85ced86b0177 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -11,6 +11,9 @@
 , dbus ? null, libffado ? null, alsa-lib ? null
 , libopus ? null, systemd ? null, db ? null
 
+# Optional build-time dependencies
+, doxygen ? null
+
 # Extra options
 , prefix ? ""
 }:
@@ -21,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: let
   enabled = pkg: pkg != null && lib.elem pkg finalAttrs.buildInputs;
   libOnly = prefix == "lib";
   withJackDbus = !libOnly && enabled dbus;
+  withDevDoc = doxygen != null;
+  devDocDir = "share/doc/${finalAttrs.pname}/html";
 in {
   pname = "${prefix}jack2";
   version = "1.9.22";
@@ -32,9 +37,9 @@ in {
     sha256 = "sha256-Cslfys5fcZDy0oee9/nM5Bd1+Cg4s/ayXjJJOSQCL4E=";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" ] ++ lib.optional withDevDoc "devdoc";
 
-  nativeBuildInputs = [ pkg-config python makeWrapper wafHook ];
+  nativeBuildInputs = [ pkg-config python makeWrapper wafHook doxygen ];
   buildInputs = lib.filter shouldUsePkg (lib.concatLists [
     [ libsamplerate eigen celt libopus db ]
     (lib.optionals (!libOnly) [
@@ -64,6 +69,9 @@ in {
     "--autostart=${if withJackDbus then "dbus" else "classic"}"
   ] ++ lib.optionals withJackDbus [
     "--dbus"
+  ] ++ lib.optionals withDevDoc [
+    "--doxygen"
+    "--htmldir=${placeholder "devdoc"}/${devDocDir}"
   ];
 
   postInstall = ''
@@ -86,6 +94,9 @@ in {
   postFixup = ''
     substituteInPlace "$dev/lib/pkgconfig/jack.pc" \
       --replace "$out/include" "$dev/include"
+
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput ${devDocDir} "$devdoc"
   '';
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };

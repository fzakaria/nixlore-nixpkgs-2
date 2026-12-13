From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adns: 1.6.1 -> 1.7.0
Date: Sun, 13 Dec 2026 02:47:16 +0000
Message-ID: <601645.patch.4f116f66d0be@nixpkgs.nixlore.dev>
In-Reply-To: <601645@nixpkgs.nixlore.dev>
References: <601645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601645/commits/4f116f66d0bed810a57459f1878d2511520078dc
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable checks and adopt the package.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ad/adns/package.nix | 56 +++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index 70c04d94aadd..6f2f4474ed67 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -2,44 +2,65 @@
   lib,
   stdenv,
   fetchurl,
-  gnum4,
   autoreconfHook,
+  gnum4,
+  iana-etc,
+  libredirect,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adns";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchurl {
     urls = [
       "https://www.chiark.greenend.org.uk/~ian/adns/ftp/adns-${finalAttrs.version}.tar.gz"
       "mirror://gnu/adns/adns-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-cTizeJt1Br1oP0UdT32FMHepGAO3s12G7GZ/D5zUAc0=";
+    hash = "sha256-L/q8SFO7HHDinmWF6hXf74sr24a2zKrQo7jJK11SbRs=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
-    gnum4
     autoreconfHook
+    gnum4
   ];
 
   configureFlags = lib.optional stdenv.hostPlatform.isStatic "--disable-dynamic";
 
   enableParallelBuilding = true;
 
-  # https://www.mail-archive.com/nix-dev@cs.uu.nl/msg01347.html for details.
-  doCheck = false;
+  # musl has a built-in protocol table. Static binaries cannot use
+  # libredirect to provide /etc/protocols in the sandbox.
+  doCheck = stdenv.hostPlatform.isMusl || !stdenv.hostPlatform.isStatic;
+  nativeCheckInputs = lib.optional (!stdenv.hostPlatform.isMusl) libredirect.hook;
+
+  preCheck =
+    if stdenv.hostPlatform.isMusl then
+      ''
+        # Match musl's strerror messages in the recorded test output.
+        substituteInPlace regress/case-{2ndservtcp,tcpautosysmissingserv}.out \
+          --replace-fail "No route to host" "Host is unreachable"
+        substituteInPlace regress/case-connfail.out \
+          --replace-fail "Socket operation on non-socket" "Not a socket"
+      ''
+    else
+      lib.optionalString finalAttrs.finalPackage.doCheck ''
+        export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols
+      '';
 
   doInstallCheck = true;
 
   installCheckPhase = ''
     runHook preInstallCheck
 
-    for prog in $out/bin/*; do
-      $prog --help > /dev/null && echo $(basename $prog) shows usage
+    for prog in "$out"/bin/*; do
+      "$prog" --version | grep -F "(GNU adns) ${finalAttrs.version}"
     done
 
     runHook postInstallCheck
@@ -51,14 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "http://www.chiark.greenend.org.uk/~ian/adns/";
     description = "Asynchronous DNS resolver library";
-    license = [
-      lib.licenses.gpl3Plus
-
-      # `adns.h` only
-      lib.licenses.lgpl2Plus
-    ];
+    homepage = "https://www.chiark.greenend.org.uk/~ian/adns/";
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        # adns.h
+        (OR [
+          gpl3Plus
+          lgpl2Plus
+        ])
+      ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
   };
 })

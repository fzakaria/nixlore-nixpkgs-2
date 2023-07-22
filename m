From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tlsclient: 1.5 -> 1.6.4
Date: Sat, 22 Jul 2023 00:50:06 +0000
Message-ID: <244744.patch.7d518f6e3771@nixpkgs.nixlore.dev>
In-Reply-To: <244744@nixpkgs.nixlore.dev>
References: <244744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244744/commits/7d518f6e37713b86ab18fc34e4fd64df44c429d1
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/tlsclient/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/admin/tlsclient/default.nix b/pkgs/tools/admin/tlsclient/default.nix
index 4df16af2344e..2cf0f0d548c5 100644
--- a/pkgs/tools/admin/tlsclient/default.nix
+++ b/pkgs/tools/admin/tlsclient/default.nix
@@ -3,31 +3,28 @@
 , fetchFromSourcehut
 , pkg-config
 , openssl
-, installShellFiles
 , gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlsclient";
-  version = "1.5";
+  version = "1.6.4";
 
   src = fetchFromSourcehut {
     owner = "~moody";
     repo = "tlsclient";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9LKx9x5Kx7Mo4EL/b89Mdsdu8NqVYxohn98XnF+IWXs=";
+    hash = "sha256-36fhY9kO6tPUuRkpk3Jv9oBRYX/SnmdZg0Rzt/A6MQE=";
   };
 
   strictDeps = true;
   enableParallelBuilding = true;
-  nativeBuildInputs = [ pkg-config installShellFiles ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
-  makeFlags = [ "tlsclient" ];
-  installPhase = ''
-    install -Dm755 -t $out/bin tlsclient
-    installManPage tlsclient.1
-  '';
+  buildFlags = [ "tlsclient" ];
+  installFlags = [ "PREFIX=$(out)" ];
+  installTargets = "tlsclient.install";
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";

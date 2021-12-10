From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: fix sync before sleep
Date: Fri, 10 Dec 2021 01:49:32 +0000
Message-ID: <149959.patch.6f11b1ffa2ee@nixpkgs.nixlore.dev>
In-Reply-To: <149959@nixpkgs.nixlore.dev>
References: <149959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149959/commits/6f11b1ffa2ee3a3f42f482f912e0f1726210d5d3
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/profile-sync-daemon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/profile-sync-daemon/default.nix b/pkgs/tools/misc/profile-sync-daemon/default.nix
index 4cca88a9b40a..e1e235c99b03 100644
--- a/pkgs/tools/misc/profile-sync-daemon/default.nix
+++ b/pkgs/tools/misc/profile-sync-daemon/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, util-linux, coreutils }:
+{ lib, stdenv, fetchFromGitHub, util-linux, coreutils, glib }:
 
 stdenv.mkDerivation rec {
   pname = "profile-sync-daemon";
@@ -15,7 +15,10 @@ stdenv.mkDerivation rec {
     PREFIX=\"\" DESTDIR=$out make install
     substituteInPlace $out/bin/profile-sync-daemon \
       --replace "/usr/" "$out/" \
+      --replace "gdbus" "${glib}/bin/gdbus" \
       --replace "sudo " "/run/wrappers/bin/sudo "
+    substituteInPlace $out/bin/psd-suspend-sync \
+      --replace "gdbus" "${glib}/bin/gdbus"
     # $HOME detection fails (and is unnecessary)
     sed -i '/^HOME/d' $out/bin/profile-sync-daemon
     substituteInPlace $out/bin/psd-overlay-helper \

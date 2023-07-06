From: "Jennifer Graul" <jennifer.graul@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ixp-manager: init at 6.3.1
Date: Thu, 06 Jul 2023 15:31:16 +0000
Message-ID: <241952.patch.ba4eb2b606df@nixpkgs.nixlore.dev>
In-Reply-To: <241952@nixpkgs.nixlore.dev>
References: <241952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241952/commits/ba4eb2b606dfdbefe1d78c404764db88cba1a8f6
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/ixp-manager/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/servers/web-apps/ixp-manager/default.nix

diff --git a/pkgs/servers/web-apps/ixp-manager/default.nix b/pkgs/servers/web-apps/ixp-manager/default.nix
new file mode 100644
index 000000000000..73c1dc440f9c
--- /dev/null
+++ b/pkgs/servers/web-apps/ixp-manager/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchFromGitHub
+, php82
+, dataDir ? "/var/lib/ixp-manager"
+}:
+
+let
+  phpPackage = php82;
+
+in phpPackage.buildComposerProject rec {
+  pname = "ixp-manager";
+  version = "6.3.1";
+
+  src = fetchFromGitHub {
+    owner = "inex";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uUTJr7xIDDV6GrzLwXOv3sQ1rU8L1iofTFCKWatMjPs=";
+  };
+
+  vendorHash = "sha256-e9cEWetCDNDcmsBWlOUW1Ek+oiNBgygWfJXg9hhKjH0=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mv $out/share/php/ixp-manager/* $out
+    rm -r $out/share
+
+    rm -rf $out/bootstrap/cache $out/storage $out/.env
+    ln -s ${dataDir}/.env $out/.env
+    ln -s ${dataDir}/storage $out/storage
+    ln -s ${dataDir}/cache $out/bootstrap/cache
+    ln -s ${dataDir}/skin $out/resources/skins/custom
+    ln -s ${dataDir}/custom.php $out/config/custom.php
+
+    runHook postInstall
+  '';
+
+  passthru = { inherit phpPackage; };
+
+  meta = with lib; {
+    description = "A full stack management platform for Internet eXchange Points (IXPs)";
+    homepage    = "https://www.ixpmanager.org/";
+    license     = licenses.gpl2Only;
+    maintainers = teams.wdz.members;
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a56cba3b54a..d00926cd8767 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9548,6 +9548,8 @@ with pkgs;
 
   ix = callPackage ../tools/misc/ix { };
 
+  ixp-manager = callPackage ../servers/web-apps/ixp-manager { };
+
   jaaa = callPackage ../applications/audio/jaaa { };
 
   jackett = callPackage ../servers/jackett { };

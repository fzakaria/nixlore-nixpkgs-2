From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] crater: init at 6.0.6
Date: Wed, 09 Nov 2022 13:36:22 +0000
Message-ID: <200379.patch.c07267b222d0@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379/commits/c07267b222d0a9003e57ea8d9fd2647fa1a42e89
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Techjar <tecknojar@gmail.com>
Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 pkgs/servers/web-apps/crater/default.nix | 57 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/servers/web-apps/crater/default.nix

diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
new file mode 100644
index 000000000000..b1501b2674d0
--- /dev/null
+++ b/pkgs/servers/web-apps/crater/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, pkgs
+, fetchzip
+, nixosTests
+, dataDir ? "/var/lib/crater"
+}:
+
+stdenv.mkDerivation rec {
+  pname = "crater";
+  version = "6.0.6";
+
+  src = fetchzip {
+    url = "https://craterapp.com/downloads/file/${version}";
+    hash = "sha256-g+T/V+iypD6H0n8y1X7m2T6xRlYxO86aVV/yxhwHVa8=";
+    extension = "zip";
+    stripRoot=false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -ra crater $out
+
+    # symlink mutable data into the nix store due to crater path requirements
+    rm -r $out/storage $out/.env $out/bootstrap/cache $out/database/database.sqlite
+    ln -s ${dataDir}/.env $out/.env
+    ln -s ${dataDir}/storage $out/storage
+    ln -s ${dataDir}/public/storage $out/public/storage
+    ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
+    ln -s ${dataDir}/database.sqlite $out/database/database.sqlite
+
+    runHook postInstall
+  '';
+
+  postPatch = ''
+    # Change default sqlite database path to absolute path since symlinks are
+    # not followed by crater/lavarel
+    substituteInPlace crater/app/Http/Controllers/V1/Installation/DatabaseConfigurationController.php \
+      --replace "database_path('database.sqlite')" "'${dataDir}/database.sqlite'"
+
+    substituteInPlace crater/config/mail.php \
+      --replace "'sendmail' => '/usr/sbin/sendmail -bs'" "'sendmail' => '${pkgs.system-sendmail}/bin/sendmail -bs'"
+  '';
+
+  passthru.tests = nixosTests.crater;
+
+  meta = with lib; {
+    description = "Free & Open Source Invoice App for Freelancers & Small Businesses";
+    license = licenses.aal ;
+    homepage = "https://craterapp.com";
+    maintainers = with maintainers; [ onny ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c859120680aa..43fcfc530a2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24193,6 +24193,8 @@ with pkgs;
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
 
+  crater = callPackage ../servers/web-apps/crater { };
+
   dendrite = callPackage ../servers/dendrite { };
 
   dex-oidc = callPackage ../servers/dex { };

From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] crater: init at 4.2.0
Date: Fri, 15 Oct 2021 23:59:34 +0000
Message-ID: <141822.patch.0a413003e75b@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822/commits/0a413003e75b9bc4cc65ec5b390bf0f6641e9d44
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Techjar <tecknojar@gmail.com>
Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 pkgs/servers/web-apps/crater/default.nix      | 56 +++++++++++++++++++
 .../web-apps/crater/remove-getpath.patch      | 17 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/servers/web-apps/crater/default.nix
 create mode 100644 pkgs/servers/web-apps/crater/remove-getpath.patch

diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
new file mode 100644
index 000000000000..638cfdfe034f
--- /dev/null
+++ b/pkgs/servers/web-apps/crater/default.nix
@@ -0,0 +1,56 @@
+{ pkgs, lib, stdenv, fetchzip, nixosTests, dataDir ? "/var/lib/crater" }:
+
+stdenv.mkDerivation rec {
+  pname = "crater";
+  version = "4.2.0";
+
+  src = fetchzip {
+    url = "https://craterapp.com/downloads/file/${version}";
+    sha256 = "sha256-7nqr4GtvW5m3qu6LJhulBbe+X7k1Thifa/X2aXFHz3Y=";
+    # postFetch is necessary because the downloaded file does not match the
+    # filename in the URL since it is a redirect. fetchzip attempts to wrongly use
+    # this name.
+    postFetch = ''unzip $downloadedFile -d $out '';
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
+    rm -R $out/storage $out/.env
+    ln -s ${dataDir}/.env $out/.env
+    ln -s ${dataDir}/storage $out/storage
+    ln -s ${dataDir}/public/storage $out/public/storage
+
+    runHook postInstall
+  '';
+
+  # getPath() returns a nix store path, which may not be valid, requiring this
+  # patch. Upstream issue can be found here:
+  # https://github.com/bytefury/crater/issues/578
+  patches = [ ./remove-getpath.patch ];
+
+  patchFlags = [ "-p1" "-d crater" ];
+
+  postPatch = ''
+    substituteInPlace crater/app/Http/Controllers/V1/Onboarding/DatabaseConfigurationController.php \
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
+    homepage = "https://craterapp.com/";
+    maintainers = with maintainers; [ matthewcroughan ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/web-apps/crater/remove-getpath.patch b/pkgs/servers/web-apps/crater/remove-getpath.patch
new file mode 100644
index 000000000000..57660381b8bb
--- /dev/null
+++ b/pkgs/servers/web-apps/crater/remove-getpath.patch
@@ -0,0 +1,17 @@
+diff --git a/app/Models/Company.php b/app/Models/Company.php
+index c02706d..0b2325c 100644
+--- a/app/Models/Company.php
++++ b/app/Models/Company.php
+@@ -24,11 +24,7 @@ class Company extends Model implements HasMedia
+         $isSystem = FileDisk::whereSetAsDefault(true)->first()->isSystem();
+ 
+         if ($logo) {
+-            if ($isSystem) {
+-                return $logo->getPath();
+-            } else {
+-                return $logo->getFullUrl();
+-            }
++            return $logo->getFullUrl();
+         }
+ 
+         return null;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b733f9de9f7c..3f0a349913e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20342,6 +20342,8 @@ with pkgs;
 
   couchpotato = callPackage ../servers/couchpotato {};
 
+  crater = callPackage ../servers/web-apps/crater { };
+
   dendrite = callPackage ../servers/dendrite { };
 
   dex-oidc = callPackage ../servers/dex { };

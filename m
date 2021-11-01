From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceportal: init at 2021-11-15
Date: Mon, 01 Nov 2021 15:40:17 +0000
Message-ID: <144131.patch.a6a21f9e2685@nixpkgs.nixlore.dev>
In-Reply-To: <144131@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131/commits/a6a21f9e2685d0b07dbd21fa5609677a887ec2c1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/misc/iceportal/default.nix | 28 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  6 +++++-
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/iceportal/default.nix

diff --git a/pkgs/tools/misc/iceportal/default.nix b/pkgs/tools/misc/iceportal/default.nix
new file mode 100644
index 000000000000..a029b156bb3f
--- /dev/null
+++ b/pkgs/tools/misc/iceportal/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "iceportal";
+  version = "2021-11-15";
+
+  src = fetchFromGitHub {
+    owner = "craftamap";
+    repo = "${pname}-api";
+    rev = "f73278c28cb5de53e6ab5ec0a99c0e606582cc3d";
+    sha256 = "0lg5iaj9pb3am7i17zfl33pv9bkwbfxaz9wc6s9m1z6mxg4s0a1y";
+  };
+
+  vendorSha256 = "1in0gf4adhlwxphqm56dyv4dn81m7v9in26nd26zjf5ggfq8s3sb";
+
+  meta = with lib; {
+    description = "client to interact with the REST API of iceportal.de";
+    longDescription = ''
+      iceportal-api is a Golang client implementation to interact with the REST
+      API of iceportal.de when connected to the WiFi-Network offered in German
+      ICE Trains.
+    '';
+    homepage = "https://github.com/craftamap/iceportal-api";
+    maintainers = [ maintainers.matthiasbeyer ];
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0c1014ba7ba..f2a1876e4958 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1370,7 +1370,11 @@ with pkgs;
     name = "use-old-cxx-abi-hook";
   } ../build-support/setup-hooks/use-old-cxx-abi.sh;
 
-  iconConvTools = callPackage ../build-support/icon-conv-tools { };
+  ical2org = callPackage ../tools/misc/ical2org {};
+
+  iceportal = callPackage ../tools/misc/iceportal {};
+
+  iconConvTools = callPackage ../build-support/icon-conv-tools {};
 
   validatePkgConfig = makeSetupHook
     { name = "validate-pkg-config"; propagatedBuildInputs = [ findutils pkg-config ]; }

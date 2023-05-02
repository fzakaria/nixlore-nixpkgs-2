From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] flottbot: init at 0.11.0
Date: Tue, 02 May 2023 09:39:56 +0000
Message-ID: <229444.patch.d761f1ca78d6@nixpkgs.nixlore.dev>
In-Reply-To: <229444@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444/commits/d761f1ca78d65dd8ed4b74fc99a18461164830db
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/flottbot/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/networking/flottbot/default.nix

diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
new file mode 100644
index 000000000000..2d8be5ba0235
--- /dev/null
+++ b/pkgs/applications/networking/flottbot/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
+buildGoModule rec {
+  pname = "flottbot";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "target";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "ykT719DOgDH+uFyrIF8UNQQwWbf6SkDmEMsjwjjAouQ=";
+  };
+
+  vendorSha256 = "sha256-HbijD5P7ttfek9gFQwXq50cI2rQ1MN3CzRmIk8mLW1g=";
+
+  subPackages = [ ];
+
+  doCheck = false; # Tries to do some networking :(
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "flottbot-([0-9.]+)" ];
+    };
+  };
+
+  meta = with lib; {
+    description = "A chatbot framework written in Go";
+    homepage = "https://github.com/target/flottbot";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bryanhonof ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 728e5837562d..21ee78a827d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29898,6 +29898,8 @@ with pkgs;
 
   errbot = callPackage ../applications/networking/errbot { };
 
+  flottbot = callPackage ../applications/networking/flottbot { };
+
   espeak-classic = callPackage ../applications/audio/espeak { };
 
   espeak-ng = callPackage ../applications/audio/espeak-ng { };

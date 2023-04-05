From: "Colin Nelson" <colin@orthros.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upspin-ui: init at unstable-2021-07-01
Date: Wed, 05 Apr 2023 18:31:09 +0000
Message-ID: <224853.patch.14944802cfc0@nixpkgs.nixlore.dev>
In-Reply-To: <224853@nixpkgs.nixlore.dev>
References: <224853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224853/commits/14944802cfc08334f388ce63aca9a51d76683972
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/upspin-ui/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/file-managers/upspin-ui/default.nix

diff --git a/pkgs/applications/file-managers/upspin-ui/default.nix b/pkgs/applications/file-managers/upspin-ui/default.nix
new file mode 100644
index 000000000000..46fcc257f82c
--- /dev/null
+++ b/pkgs/applications/file-managers/upspin-ui/default.nix
@@ -0,0 +1,27 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "upspin-ui";
+  version = "2021-07-01";
+
+  src = fetchFromGitHub {
+    owner = "upspin";
+    repo = "augie";
+    rev = "798945a1f13394a5ab2d79bfdf1a68d87b797151";
+    sha256 = "sha256-lDmYb2C5dSrjFYcEEp/PK1J3rq6LVGlOGQM242tD+4M=";
+  };
+
+  vendorSha256 = "sha256-JARX6yptKvYddli8Kw0PZd627nKiNyrTtXqnAR6o6rE=";
+
+  # No upstream tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "upspin-ui presents a web interface to the Upspin name space, and also provides a facility to sign up an Upspin user and deploy an upspinserver to Google Cloud Platform";
+    homepage = "https://upspin.io";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ orthros ];
+    platforms = platforms.linux;
+    mainProgram = "upspin-ui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b31acb068c1..5e6fbc6f4ac7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38913,6 +38913,8 @@ with pkgs;
 
   unityhub = callPackage ../development/tools/unityhub { };
 
+  upspin-ui = callPackage ../applications/file-managers/upspin-ui { };
+
   urbit = callPackage ../misc/urbit { };
 
   usb-reset = callPackage ../applications/misc/usb-reset { };

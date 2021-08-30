From: "Peter Woodman" <peter@shortbus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2l: init at 1.2.2
Date: Mon, 30 Aug 2021 16:21:19 +0000
Message-ID: <136199.patch.7f8a141a94bc@nixpkgs.nixlore.dev>
In-Reply-To: <136199@nixpkgs.nixlore.dev>
References: <136199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136199/commits/7f8a141a94bc5d6cbc2b3ab0b242f63d275403f8
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allowGoReference seems unavoidable without patching the test suite
---
 pkgs/tools/security/oauth2l/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/security/oauth2l/default.nix

diff --git a/pkgs/tools/security/oauth2l/default.nix b/pkgs/tools/security/oauth2l/default.nix
new file mode 100644
index 000000000000..c9984390b817
--- /dev/null
+++ b/pkgs/tools/security/oauth2l/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub, ... }:
+
+buildGoModule rec {
+  pname = "oauth2l";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-HOUy+F4WCZE9NA9Z9uIENTOTv+F9iHQmeNIvH8YCPSk=";
+  };
+
+  vendorSha256 = null;
+
+  # the test suite's use of runtime.Caller(0) to find relative file paths is incompatible with -trimpath
+  allowGoReference = true;
+
+  # as it's a utility that drops files in your homedir, it needs writable home.
+  preCheck = ''
+    # failed to read configuration:  mkdir /homeless-shelter: permission denied
+    export HOME=$TMPDIR
+  '';
+
+  meta = {
+    description = "A tool for working with Google OAuth 2.0";
+    homepage = "https://github.com/google/oauth2l";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pjjw ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16abc141d983..9a6dfaa74bf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20095,6 +20095,8 @@ with pkgs;
     buildGoModule = buildGo115Module;
   };
 
+  oauth2l = callPackage ../tools/security/oauth2l { };
+
   openbgpd = callPackage ../servers/openbgpd { };
 
   openafs_1_8 = callPackage ../servers/openafs/1.8 { tsmbac = null; ncurses = null; };

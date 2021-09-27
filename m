From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soco-cli: init at 0.4.21
Date: Mon, 27 Sep 2021 17:42:55 +0000
Message-ID: <139649.patch.7f13f6b39738@nixpkgs.nixlore.dev>
In-Reply-To: <139649@nixpkgs.nixlore.dev>
References: <139649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139649/commits/7f13f6b397387dbc1d5f0a90437c4bb32a1449a5
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/soco-cli/default.nix | 28 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/audio/soco-cli/default.nix

diff --git a/pkgs/tools/audio/soco-cli/default.nix b/pkgs/tools/audio/soco-cli/default.nix
new file mode 100644
index 000000000000..35a7d8b180ff
--- /dev/null
+++ b/pkgs/tools/audio/soco-cli/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "soco-cli";
+  version = "0.4.21";
+
+  src = fetchFromGitHub rec {
+    owner = "avantrec";
+    repo = "soco-cli";
+    rev = "v${version}";
+    sha256 = "1kz2zx59gjfs01jiyzmps8j6yca06yqn6wkidvdk4s3izdm0rarw";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    soco
+    tabulate
+    rangehttpserver
+    fastapi
+    uvicorn
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/avantrec/soco-cli";
+    description = "Command-line interface to control Sonos sound systems";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ajgrf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index add6df83af21..769866c4cc90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19039,6 +19039,8 @@ with pkgs;
 
   socket_wrapper = callPackage ../development/libraries/socket_wrapper { };
 
+  soco-cli = callPackage ../tools/audio/soco-cli { };
+
   sofia_sip = callPackage ../development/libraries/sofia-sip {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
   };

From: "Tristan Pemble" <tpemble@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker-compose-wait: init at 2.9.0
Date: Tue, 21 Sep 2021 05:04:41 +0000
Message-ID: <138777.patch.1f9a21e56a08@nixpkgs.nixlore.dev>
In-Reply-To: <138777@nixpkgs.nixlore.dev>
References: <138777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138777/commits/1f9a21e56a0860c0b154d193df52426bd7bbd86b
X-GitHub-Login: tristanpemble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/docker-compose-wait/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/docker-compose-wait/default.nix

diff --git a/pkgs/tools/misc/docker-compose-wait/default.nix b/pkgs/tools/misc/docker-compose-wait/default.nix
new file mode 100644
index 000000000000..1f5f2a29e9d7
--- /dev/null
+++ b/pkgs/tools/misc/docker-compose-wait/default.nix
@@ -0,0 +1,26 @@
+{ pkgs
+, lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "docker-compose-wait";
+  version = "2.9.0";
+
+  src = fetchFromGitHub {
+    owner = "ufoscout";
+    repo = pname;
+    rev = version;
+    sha256 = "141m8ll9fm3863fgp8pcy8sgv5ills9kskzb3ymdi1ppwdq2hzhm";
+  };
+
+  cargoSha256 = "000kb8ahkzbr2w60rsx3qchdjhkiy9g44c9b9qjq3krqi242fqp6";
+
+  meta = with lib; {
+    description = "A small command-line utility to wait for other docker images to be started while using docker-compose.";
+    homepage = "https://github.com/ufoscout/docker-compose-wait";
+    license = licenses.asl20;
+    maintainers = [ maintainers.tristanpemble ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adafebaa1215..0021ce3bd832 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -366,6 +366,8 @@ with pkgs;
 
   docker-compose = python3Packages.callPackage ../applications/virtualization/docker-compose {};
 
+  docker-compose-wait = callPackage ../tools/misc/docker-compose-wait {};
+
   docker-ls = callPackage ../tools/misc/docker-ls { };
 
   docker-slim = callPackage ../applications/virtualization/docker-slim { };

From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src-cli: init at 4.5.0
Date: Tue, 13 Dec 2022 16:06:30 +0000
Message-ID: <205931.patch.530e9ee1e918@nixpkgs.nixlore.dev>
In-Reply-To: <205931@nixpkgs.nixlore.dev>
References: <205931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205931/commits/530e9ee1e9188bee421f0306735a00871c4d8ccf
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../tools/misc/src-cli/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/misc/src-cli/default.nix

diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
new file mode 100644
index 000000000000..4e06466709c6
--- /dev/null
+++ b/pkgs/development/tools/misc/src-cli/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "src-cli";
+  version = "4.5.0";
+
+  src = fetchFromGitHub {
+    owner = "sourcegraph";
+    repo = "src-cli";
+    rev = "${version}";
+    sha256 = "sha256-sCZDe5p71WQN/tIt/DcTXWOiYso4fvh+U3jXkguOGrQ=";
+  };
+
+  vendorSha256 = "sha256-7JgcT1cGDtYGoT6QLPZ4fk40AzT3uv15VXk+Fgcl2S8=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Command line interface to Sourcegraph";
+    homepage = "https://github.com/sourcegraph/src-cli";
+    changelog = "https://github.com/sourcegraph/src-cli/blob/${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ loicreynier ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7eac3c6e11c9..391242798afa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18055,6 +18055,8 @@ with pkgs;
 
   sqlmap = with python3Packages; toPythonApplication sqlmap;
 
+  src-cli = callPackage ../development/tools/misc/src-cli { };
+
   sselp = callPackage ../tools/X11/sselp{ };
 
   statix = callPackage ../tools/nix/statix { };

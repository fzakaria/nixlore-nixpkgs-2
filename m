From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cod: init at unstable-2020-09-10
Date: Thu, 10 Sep 2020 19:50:03 +0000
Message-ID: <97700.patch.ca682af5eae0@nixpkgs.nixlore.dev>
In-Reply-To: <97700@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700/commits/ca682af5eae0fddefb72981fd75480fb5525c73a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cod/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/cod/default.nix

diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
new file mode 100644
index 000000000000..945f4c61f1d2
--- /dev/null
+++ b/pkgs/tools/misc/cod/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "cod";
+  version = "unstable-2020-09-10";
+
+  goPackagePath = "cod";
+
+  src = fetchFromGitHub {
+    owner = "dim-an";
+    repo = pname;
+    rev = "ae68da08339471dd278d6df79abbfd6fe89a10fe";
+    sha256 = "1l3gn9v8dcy72f5xq9hwbkvkis0vp4dp8qyinsrii3acmhksg9v6";
+  };
+
+  vendorSha256 = "1arllkiz1hk12hq5b2zpg3f8i9lxl66mil5sdv8gnhflmb37vbv3";
+
+  buildFlagsArray = [ "-ldflags=-X main.GitSha=${src.rev}" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Tool for generating Bash/Zsh autocompletions based on `--help` output";
+    homepage = src.meta.homepage;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71a8e0c83688..062ceefccfba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -948,6 +948,8 @@ in
 
   cloud-custodian = python3Packages.callPackage ../tools/networking/cloud-custodian  { };
 
+  cod = callPackage ../tools/misc/cod { };
+
   codespell = with python3Packages; toPythonApplication codespell;
 
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader {};

From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplotask: init at 1.7.0
Date: Tue, 06 Jun 2023 20:34:25 +0000
Message-ID: <236340.patch.2296c8140017@nixpkgs.nixlore.dev>
In-Reply-To: <236340@nixpkgs.nixlore.dev>
References: <236340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236340/commits/2296c81400179533c241c2da3500d0b7215d81ef
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/simplotask/default.nix | 37 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/admin/simplotask/default.nix

diff --git a/pkgs/tools/admin/simplotask/default.nix b/pkgs/tools/admin/simplotask/default.nix
new file mode 100644
index 000000000000..b74af6d26266
--- /dev/null
+++ b/pkgs/tools/admin/simplotask/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "simplotask";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "umputun";
+    repo = "spot";
+    rev = "v${version}";
+    hash = "sha256-aacG/s/zo4gMBsRug2i7vUyu1WUg3s+F8wtLsSVt7HQ=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s -w"
+    "-X main.revision=v${version}"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/{secrets,spot-secrets}
+    installManPage *.1
+  '';
+
+  meta = with lib; {
+    description = "A tool for effortless deployment and configuration management";
+    homepage = "https://simplotask.com/";
+    maintainers = with maintainers; [ sikmir ];
+    license = licenses.mit;
+    mainProgram = "spot";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5a144c030c2..89bb381d4568 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12424,6 +12424,8 @@ with pkgs;
 
   simple-mtpfs = callPackage ../tools/filesystems/simple-mtpfs { };
 
+  simplotask = callPackage ../tools/admin/simplotask { };
+
   simpleproxy = callPackage ../tools/networking/simpleproxy { };
 
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };

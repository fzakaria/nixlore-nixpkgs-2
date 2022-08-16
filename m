From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add top-level entry
Date: Tue, 16 Aug 2022 21:23:27 +0000
Message-ID: <187024.patch.5a4313dfa6bb@nixpkgs.nixlore.dev>
In-Reply-To: <187024@nixpkgs.nixlore.dev>
References: <187024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187024/commits/5a4313dfa6bb523f742218d023bba0cfbc01de85
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/pocketbase/default.nix | 39 --------------------
 pkgs/servers/pocketbase/default.nix         | 41 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 43 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/web/pocketbase/default.nix
 create mode 100644 pkgs/servers/pocketbase/default.nix

diff --git a/pkgs/development/web/pocketbase/default.nix b/pkgs/development/web/pocketbase/default.nix
deleted file mode 100644
index 7e8ecb737055..000000000000
--- a/pkgs/development/web/pocketbase/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-buildGoModule rec {
-  pname = "pocketbase";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "pocketbase";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-uDseJmuK6SI3e2ICqr8SJ0iKOVCXONueZUJ6J8MKwYE=";
-  };
-
-  vendorSha256 = "sha256-8IiY/gjK8m2ntOXyG84HMiyT4GK3CgDTRG1DB+v0jAs=";
-
-  # This is the released subpackage from upstream repo
-  subPackages = [ "examples/base" ];
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/pocketbase/pocketbase.Version=${version}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/base $out/bin/pocketbase
-  '';
-
-  meta = with lib; {
-    description = "Open Source realtime backend in 1 file";
-    homepage = "https://github.com/pocketbase/pocketbase";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
-  };
-}
diff --git a/pkgs/servers/pocketbase/default.nix b/pkgs/servers/pocketbase/default.nix
new file mode 100644
index 000000000000..b02ba47cb326
--- /dev/null
+++ b/pkgs/servers/pocketbase/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "pocketbase";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "pocketbase";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uDseJmuK6SI3e2ICqr8SJ0iKOVCXONueZUJ6J8MKwYE=";
+  };
+
+  vendorSha256 = "sha256-8IiY/gjK8m2ntOXyG84HMiyT4GK3CgDTRG1DB+v0jAs=";
+
+  # This is the released subpackage from upstream repo
+  subPackages = [ "examples/base" ];
+
+  CGO_ENABLED = 0;
+
+  # Upstream build instructions
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pocketbase/pocketbase.Version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/base $out/bin/pocketbase
+  '';
+
+  meta = with lib; {
+    description = "Open Source realtime backend in 1 file";
+    homepage = "https://github.com/pocketbase/pocketbase";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 359aff33b8ae..aa2d8e771644 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9828,6 +9828,8 @@ with pkgs;
 
   podiff = callPackage ../tools/text/podiff { };
 
+  pocketbase = callPackage ../servers/pocketbase { };
+
   podman = callPackage ../applications/virtualization/podman/wrapper.nix { };
   podman-unwrapped = callPackage ../applications/virtualization/podman { };
 

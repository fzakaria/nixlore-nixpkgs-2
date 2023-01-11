From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eris-go: init at 20230114
Date: Wed, 11 Jan 2023 23:11:39 +0000
Message-ID: <210271.patch.2ffac7c98b95@nixpkgs.nixlore.dev>
In-Reply-To: <210271@nixpkgs.nixlore.dev>
References: <210271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210271/commits/2ffac7c98b956a07dc0a8842f8d1981444f46661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/eris-go/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/servers/eris-go/default.nix

diff --git a/pkgs/servers/eris-go/default.nix b/pkgs/servers/eris-go/default.nix
new file mode 100644
index 000000000000..554aecfacbf8
--- /dev/null
+++ b/pkgs/servers/eris-go/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitea }:
+
+buildGoModule rec {
+  pname = "eris-go";
+  version = "20230114";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "eris";
+    repo = pname;
+    rev = version;
+    hash = "sha256-cJvSIeS9fKUJP5p7ZTH7Wi+UcBXeCS32Twhv6jBT+9Q=";
+  };
+
+  vendorHash = "sha256-DDV7LUnGnf24qQ2I9I4MDUx87s1+yDhisVz/Jw4XU6k=";
+
+  postInstall = "ln -s $out/bin/eris-get $out/bin/eris-put";
+  # eris-get is a multicall binary
+
+  meta = src.meta // {
+    description = "Implementation of ERIS for Go";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "eris-get";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b49181de1abf..0af8160b47cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6876,6 +6876,8 @@ with pkgs;
 
   endlessh-go = callPackage ../servers/endlessh-go { };
 
+  eris-go = callPackage ../servers/eris-go { };
+
   ericw-tools = callPackage ../applications/misc/ericw-tools { stdenv = gcc10StdenvCompat; };
 
   cryfs = callPackage ../tools/filesystems/cryfs { };

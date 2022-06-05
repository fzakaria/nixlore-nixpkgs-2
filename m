From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockdump: init at unstable-2022-05-27
Date: Sun, 05 Jun 2022 14:15:27 +0000
Message-ID: <176399.patch.78e63da285a7@nixpkgs.nixlore.dev>
In-Reply-To: <176399@nixpkgs.nixlore.dev>
References: <176399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176399/commits/78e63da285a7658cbb84e70bbe84cecc609021a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sockdump/default.nix | 25 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/networking/sockdump/default.nix

diff --git a/pkgs/tools/networking/sockdump/default.nix b/pkgs/tools/networking/sockdump/default.nix
new file mode 100644
index 000000000000..1a9186646651
--- /dev/null
+++ b/pkgs/tools/networking/sockdump/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, python3, bcc }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sockdump";
+  version = "unstable-2022-05-27";
+
+  src = fetchFromGitHub {
+    owner = "mechpen";
+    repo = pname;
+    rev = "4bb689933f253d4f58c8bb81b992cc883068e873";
+    hash = "sha256-B2ob4k29kgPA4JMtwr0Ma7vQeDRHL/vTFAJxhdS8ShA=";
+  };
+
+  propagatedBuildInputs = [ bcc ];
+
+  format = "other"; # none
+
+  installPhase = "install -D ${pname}.py $out/bin/${pname}";
+
+  meta = src.meta // {
+    description = "Dump unix domain socket traffic with bpf";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98f94a756695..1272989e93cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10402,6 +10402,8 @@ with pkgs;
     jdk = jdk11;
   };
 
+  sockdump = callPackage ../tools/networking/sockdump { };
+
   spglib = callPackage ../development/libraries/spglib {
     inherit (llvmPackages) openmp;
   };

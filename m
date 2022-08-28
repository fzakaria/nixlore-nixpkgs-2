From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ferretdb: init at 0.5.2
Date: Sun, 28 Aug 2022 09:16:25 +0000
Message-ID: <188584.patch.47d930d9e75b@nixpkgs.nixlore.dev>
In-Reply-To: <188584@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584/commits/47d930d9e75bd0f26960fc0fd45f077a79b13e88
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/ferretdb/default.nix | 36 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/servers/nosql/ferretdb/default.nix

diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
new file mode 100644
index 000000000000..ac958c48f902
--- /dev/null
+++ b/pkgs/servers/nosql/ferretdb/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+, tree
+}:
+buildGoModule rec {
+  pname = "FerretDB";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "FerretDB";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WSdscZ1/Dix83RE95Iv61rdaSBWx1GMi6qOIPNus+ZI=";
+  };
+
+  vendorSha256 = "sha256-fGmGE08w9w2QnBVdMZ2IKo8Zq3euJGCBVTTHNKYFY3U=";
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/ferretdb" ];
+
+  # We cannot run the `go generate` command since it requires full git history
+  # (deepClone and leaveDotGit does not seem to help)
+  preBuild = ''
+    echo ${version} > internal/util/version/gen/version.txt
+  '';
+
+  meta = with lib; {
+    description = "A truly Open Source MongoDB alternative";
+    homepage = "https://github.com/FerretDB/FerretDB";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97690ce0b1f3..de096884018d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22489,6 +22489,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  ferretdb = callPackage ../servers/nosql/ferretdb { };
+
   felix = callPackage ../servers/felix { };
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };

From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] goflow2-1_x: init at 1.3.7
Date: Wed, 17 May 2023 20:04:51 +0000
Message-ID: <232490.patch.238db9c66b05@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490/commits/238db9c66b05a612ade09101cf6b84d9bfde37d6
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/goflow2/1.x.nix | 32 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  4 +++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/goflow2/1.x.nix

diff --git a/pkgs/tools/networking/goflow2/1.x.nix b/pkgs/tools/networking/goflow2/1.x.nix
new file mode 100644
index 000000000000..b1e2ccfc123e
--- /dev/null
+++ b/pkgs/tools/networking/goflow2/1.x.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "goflow2";
+  version = "1.3.7";
+
+  src = fetchFromGitHub {
+    owner = "netsampler";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ORLmo+AYIXVtoacbpuHQkTG+GaI1kjaCE52opMD905M=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
+  vendorHash = "sha256-jWm/061alLKTzn53uKun1qj2TM77pjltQlZl1/dTd80=";
+
+  meta = with lib; {
+    description = "High performance sFlow/IPFIX/NetFlow Collector";
+    homepage = "https://github.com/netsampler/goflow2";
+    license = licenses.bsd3;
+    maintainers = teams.wdz.members;
+    mainProgram = "goflow2";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d07d60bdb20..3f3d277a7bcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1880,7 +1880,9 @@ with pkgs;
 
   goflow = callPackage ../tools/networking/goflow { };
 
-  goflow2 = callPackage ../tools/networking/goflow2 { };
+  goflow2-1_x = callPackage ../tools/networking/goflow2/1.x.nix { };
+  goflow2-2_x = callPackage ../tools/networking/goflow2 { };
+  goflow2 = goflow2-1_x;
 
   gofu = callPackage ../applications/misc/gofu { };
 

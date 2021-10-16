From: "Iury Fukuda" <zbioe@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] kumactl: init at 1.3.1
Date: Sat, 16 Oct 2021 09:15:06 +0000
Message-ID: <141858.patch.063f1e252a68@nixpkgs.nixlore.dev>
In-Reply-To: <141858@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858/commits/063f1e252a6840deb0b318d2edc4137aa252255f
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kumactl/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/kumactl/default.nix

diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
new file mode 100644
index 000000000000..449ada7d139e
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kumactl/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+let
+  version = "1.3.1";
+  pname = "kumactl";
+  home = "github.com/kumahq/kuma";
+in buildGoModule {
+  inherit pname version;
+  src = fetchFromGitHub {
+    owner = "kumahq";
+    repo = "kuma";
+    rev = version;
+    sha256 = "0b554cngg2j3wnadpqwhq3dv3la8vvvzyww2diw4il4gl4j6xj0j";
+  };
+
+  vendorSha256 = "0r26h4vp11wbl7nk3y7c22p60q7lspy8nr58khxyczdqjk6wrdjp";
+
+  subPackages = [ "app/kumactl" ];
+
+  ldflags = let
+    prefix = "${home}/pkg/version";
+  in [
+    "-s" "-w"
+    "-X ${prefix}.version=${version}"
+    "-X ${prefix}.gitTag=${version}"
+    "-X ${prefix}.gitCommit=${version}"
+    "-X ${prefix}.buildDate=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Kuma service mesh controller";
+    homepage = "https://kuma.io/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ zbioe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fad6cdb25d07..2955ce61028d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26062,6 +26062,8 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
+  kumactl = callPackage ../applications/networking/cluster/kumactl/default.nix { };
+
   kile-wl = callPackage ../applications/misc/kile-wl { };
 
   kiln = callPackage ../applications/misc/kiln { };

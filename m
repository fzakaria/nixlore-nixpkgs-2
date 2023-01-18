From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium: init at 1.12.5
Date: Wed, 18 Jan 2023 21:55:46 +0000
Message-ID: <211457.patch.3f93c05ed515@nixpkgs.nixlore.dev>
In-Reply-To: <211457@nixpkgs.nixlore.dev>
References: <211457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211457/commits/3f93c05ed515493c473acc79aa4886319db98300
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cilium/default.nix | 35 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/networking/cilium/default.nix

diff --git a/pkgs/tools/networking/cilium/default.nix b/pkgs/tools/networking/cilium/default.nix
new file mode 100644
index 000000000000..5ffa36e7dec8
--- /dev/null
+++ b/pkgs/tools/networking/cilium/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildGoModule, fetchFromGitHub, subPackages ? [] }:
+
+buildGoModule rec {
+  pname = "cilium";
+  version = "1.12.5";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "cilium";
+    rev = "v${version}";
+    sha256 = "sha256-0l+WENMh4Tewe1FOWhwbOn6b8jYgbifyuFuaGOYX6nk=";
+  };
+
+  vendorSha256 = null;
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.Version=${version}"
+    "-X main.Commit=${version}"
+    "-X main.Program=cilium"
+  ];
+
+  inherit subPackages;
+
+  # level=error msg="unable to open \"/sys/devices/system/cpu/possible\"" error="open /sys/devices/system/cpu/possible: no such file or directory" subsys=datapath-loader
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Cilium CNI plugin";
+    homepage = "https://github.com/cilium/cilium/";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ starcraft66 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 354fa60ea1e9..27c5cc37a976 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,6 +326,10 @@ with pkgs;
 
   cfn-nag = callPackage ../development/tools/cfn-nag { };
 
+  buildCilium = subPackages: callPackage ../tools/networking/cilium/default.nix { inherit subPackages; };
+  cilium = buildCilium [];
+  cni-plugin-cilium = buildCilium ["plugins/cilium-cni"];
+
   circumflex = callPackage ../applications/networking/circumflex { };
 
   cxx-rs = callPackage ../development/libraries/cxx-rs { };

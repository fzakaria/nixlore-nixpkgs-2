From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dae: init at 0.1.5
Date: Mon, 27 Mar 2023 13:33:41 +0000
Message-ID: <223389.patch.405977f9064a@nixpkgs.nixlore.dev>
In-Reply-To: <223389@nixpkgs.nixlore.dev>
References: <223389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223389/commits/405977f9064aab729d10ed950a52c024d8aeae28
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: oluceps <i@oluceps.uk>
Co-authored-by: NickCao <nickcao@nichi.co>
---
 pkgs/tools/networking/dae/default.nix | 47 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/networking/dae/default.nix

diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
new file mode 100644
index 000000000000..cf193b73c76a
--- /dev/null
+++ b/pkgs/tools/networking/dae/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, clang
+, fetchFromGitHub
+, buildGoModule
+}:
+buildGoModule rec {
+  pname = "dae";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "daeuniverse";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-EoStRmyYOtvG5ejtvHWNe9IIeE77hqp1OXBhRdxCYHs=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-vxHufE3538l6zIcozFcrNhl+2sG1PtzkVxC0NyL3WMU=";
+
+  proxyVendor = true;
+
+  nativeBuildInputs = [ clang ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/daeuniverse/dae/cmd.Version=${version}"
+    "-X github.com/daeuniverse/dae/common/consts.MaxMatchSetLen_=64"
+  ];
+
+  preBuild = ''
+    make CFLAGS="-D__REMOVE_BPF_PRINTK -fno-stack-protector" \
+    NOSTRIP=y \
+    ebpf
+  '';
+
+  # network required
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Linux high-performance transparent proxy solution based on eBPF";
+    homepage = "https://github.com/daeuniverse/dae";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ oluceps ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c248e8219771..e9f145165017 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -492,6 +492,8 @@ with pkgs;
 
   cryptowatch-desktop = callPackage ../applications/finance/cryptowatch { };
 
+  dae = callPackage ../tools/networking/dae { };
+
   databricks-sql-cli = python3Packages.callPackage ../applications/misc/databricks-sql-cli { };
 
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };

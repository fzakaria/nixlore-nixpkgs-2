From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] resource-agents: init at 4.8.0
Date: Mon, 19 Apr 2021 21:24:49 +0000
Message-ID: <119904.patch.37d6dd82e0f6@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/37d6dd82e0f6bc9732fd1123692e168941d97c45
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/resource-agents/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/linux/resource-agents/default.nix

diff --git a/pkgs/os-specific/linux/resource-agents/default.nix b/pkgs/os-specific/linux/resource-agents/default.nix
new file mode 100644
index 000000000000..bc334e65c8ad
--- /dev/null
+++ b/pkgs/os-specific/linux/resource-agents/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, python3
+, glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "resource-agents";
+  version = "4.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ClusterLabs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256:1mdrwr3yqdqaifh3ynnhzdc59yfn4x00iygxqvh33p53jgf7cqir";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    python3
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ClusterLabs/resource-agents";
+    description = "Combined repository of OCF agents from the RHCS and Linux-HA projects";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ryantm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34cf48f154d6..76c8e320f4fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20601,6 +20601,8 @@ in
 
   regionset = callPackage ../os-specific/linux/regionset { };
 
+  resource-agents = callPackage ../os-specific/linux/resource-agents { };
+
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
   riscv-pk = callPackage ../misc/riscv-pk { };

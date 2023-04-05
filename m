From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwru: init at 0.0.9
Date: Wed, 05 Apr 2023 22:06:12 +0000
Message-ID: <224886.patch.b4bf80033616@nixpkgs.nixlore.dev>
In-Reply-To: <224886@nixpkgs.nixlore.dev>
References: <224886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224886/commits/b4bf8003361649a819a428f3e218d237b7c037fe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pwru/default.nix | 45 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/networking/pwru/default.nix

diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
new file mode 100644
index 000000000000..6ac25c207355
--- /dev/null
+++ b/pkgs/tools/networking/pwru/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, llvmPackages_12
+}:
+
+buildGoModule rec {
+  pname = "pwru";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "pwru";
+    rev = "v${version}";
+    hash = "sha256-muBt4sJ77rM3ydan6T7qlnbBW+B5NGIzyIElPDRo40s=";
+  };
+
+  # needed to build bpf libs
+  hardeningDisable = [ "stackprotector" ];
+
+  nativeBuildInputs = [
+    llvmPackages_12.clang
+    llvmPackages_12.libllvm
+  ];
+
+  preBuild = ''
+    echo "0-3" > system-cpu-possible
+    sed -i.bak vendor/github.com/cilium/ebpf/internal/cpu.go -e "s|/sys/devices/system/cpu/possible|$(realpath system-cpu-possible)|"
+
+    go generate
+
+    mv vendor/github.com/cilium/ebpf/internal/cpu.go{.bak,}
+  '';
+
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" "-X github.com/cilium/pwru/internal/pwru.Version=${version}" ];
+
+  meta = with lib; {
+    description = "Packet, where are you? -- eBPF-based Linux kernel networking debugger";
+    homepage = "https://github.com/cilium/pwru";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1f44d0b9895..0e2cf30f4a72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -636,6 +636,8 @@ with pkgs;
 
   ptouch-print = callPackage ../misc/ptouch-print { };
 
+  pwru = callPackage ../tools/networking/pwru { };
+
   demoit = callPackage ../servers/demoit { };
 
   deviceTree = callPackage ../os-specific/linux/device-tree { };

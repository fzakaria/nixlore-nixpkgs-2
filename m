From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium: init at 1.13.3
Date: Sun, 28 May 2023 16:18:52 +0000
Message-ID: <234643.patch.ea474a159623@nixpkgs.nixlore.dev>
In-Reply-To: <234643@nixpkgs.nixlore.dev>
References: <234643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234643/commits/ea474a15962367d084f7d109a120641ca5a55e13
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/cilium/default.nix | 36 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/servers/cilium/default.nix

diff --git a/pkgs/servers/cilium/default.nix b/pkgs/servers/cilium/default.nix
new file mode 100644
index 000000000000..800ed392b866
--- /dev/null
+++ b/pkgs/servers/cilium/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "cilium";
+  version = "1.13.3";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "cilium";
+    rev = "v${version}";
+    hash = "sha256-LJCWhiPZL0thaIyRsVcJW8AE0/o4aqS2SJSbMNhm1mE=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  excludedPackages = [
+    #Makes the build fail because it excpects specific kernel parameters
+    "probes"
+    #Failes because it's unable to start gops: mkdir /homeless-shelter: permission denied
+    "test"
+  ];
+
+
+  meta = with lib; {
+    description = "open source, cloud native solution for providing, securing, and observing network connectivity between workloads, EBPF-based Networking, Security, and Observability";
+    homepage = "https://cilium.io/";
+    changelog = "https://github.com/cilium/cilium/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ janik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51898095899d..b16cdfc7b6a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6243,6 +6243,8 @@ with pkgs;
 
   cicero-tui = callPackage ../tools/misc/cicero-tui { };
 
+  cilium = callPackage ../servers/cilium { };
+
   cilium-cli = callPackage ../applications/networking/cluster/cilium { };
 
   cjdns = callPackage ../tools/networking/cjdns { };

From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigerbeetle: init at 2023-02-13-weekly
Date: Sun, 02 Oct 2022 16:53:00 +0000
Message-ID: <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
In-Reply-To: <194099@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099/commits/e9a48b35f5ed60e485e3adcffe9354134933eda1
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tigerbeetle/default.nix | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/servers/tigerbeetle/default.nix

diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
new file mode 100644
index 000000000000..3cad2aa4ee45
--- /dev/null
+++ b/pkgs/servers/tigerbeetle/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, zig_0_9
+}:
+stdenv.mkDerivation rec {
+  pname = "tigerbeetle";
+  version = "2023-02-13-weekly";
+
+  src = fetchFromGitHub {
+    owner = "tigerbeetledb";
+    repo = "tigerbeetle";
+    rev = version;
+    hash = "sha256-OcVLFnzW140Drx/jQ6p3eW1ZDGXrRSM6eQ47L+Ub54A=";
+  };
+
+  nativeBuildInputs = [ zig_0_9 ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME="$(mktemp -d)"
+    zig build -Dcpu=baseline -Drelease-safe
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv zig-out/bin/tigerbeetle $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A distributed financial accounting database designed for mission critical safety and performance";
+    homepage = "https://github.com/tigerbeetledb/tigerbeetle";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee84cd2bbd1..8649dc0e873e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25324,6 +25324,8 @@ with pkgs;
 
   thanos = callPackage ../servers/monitoring/thanos { };
 
+  tigerbeetle = callPackage ../servers/tigerbeetle { };
+
   trafficserver = callPackage ../servers/http/trafficserver { };
 
   inherit (callPackages ../servers/http/tomcat { })

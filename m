From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] netmeta: init at unstable-2023-03-16
Date: Wed, 17 May 2023 20:04:48 +0000
Message-ID: <232490.patch.519dc43336de@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490/commits/519dc43336de4f2646af0a35eb82149a4de26992
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netmeta/default.nix | 41 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/networking/netmeta/default.nix

diff --git a/pkgs/tools/networking/netmeta/default.nix b/pkgs/tools/networking/netmeta/default.nix
new file mode 100644
index 000000000000..0afd701599af
--- /dev/null
+++ b/pkgs/tools/networking/netmeta/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, clickhouse-23_3_x
+, goflow2-1_x
+, goose
+}:
+
+buildGoModule {
+  pname = "netmeta";
+  version = "unstable-2023-10-26";
+
+  src = fetchFromGitHub {
+    owner = "monogon-dev";
+    repo = "NetMeta";
+    rev = "300481fd168e023f76ca37db219eeeaa92960883";
+    hash = "sha256-NojxziLuUuYdlbqAA7yqmNVczPANENnXnckOMv+EqnU=";
+  };
+
+  subPackages = [
+    "cmd/portmirror"
+    "cmd/reconciler"
+    "cmd/risinfo"
+  ];
+
+  vendorHash = "sha256-sgv3WhtqMcZoUYmBBBKhgNtpRYdW9dMWbB+4L3Gyv5E=";
+
+  passthru = {
+    clickhouse = clickhouse-23_3_x;
+    goflow2 = goflow2-1_x;
+    goose = goose;
+  };
+
+  meta = with lib; {
+    description = "A scalable network observability toolkit optimized for performance";
+    homepage = "https://github.com/monogon-dev/NetMeta";
+    license = licenses.asl20;
+    maintainers = teams.wdz.members;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d1b7bf80480..9d07d60bdb20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2002,6 +2002,8 @@ with pkgs;
 
   near-cli = callPackage ../tools/misc/near-cli { };
 
+  netmeta = callPackage ../tools/networking/netmeta { };
+
   networkd-notify = python3Packages.callPackage ../tools/networking/networkd-notify {
     systemd = pkgs.systemd;
   };

From: "viktornordling" <viktor.nordling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmctl: init at 1.93.1
Date: Mon, 28 Aug 2023 11:32:28 +0000
Message-ID: <251953.patch.2465699e505d@nixpkgs.nixlore.dev>
In-Reply-To: <251953@nixpkgs.nixlore.dev>
References: <251953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251953/commits/2465699e505d70eb0a33a9a51f808968493e3f7f
X-GitHub-Login: viktornordling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/vmctl/default.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/monitoring/vmctl/default.nix

diff --git a/pkgs/servers/monitoring/vmctl/default.nix b/pkgs/servers/monitoring/vmctl/default.nix
new file mode 100644
index 0000000000000..18d91e1503826
--- /dev/null
+++ b/pkgs/servers/monitoring/vmctl/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "vmctl";
+  version = "1.93.1";
+
+  src = fetchFromGitHub {
+    owner = "VictoriaMetrics";
+    repo = "VictoriaMetrics";
+    rev = "v${version}";
+    sha256 = "sha256-52OY4sZ2UI+p6+QYkRW8Ov9SbLPKmvgvgV7rhfo0tAY=";
+  };
+
+  ldflags = ["-s" "-w" "-X github.com/VictoriaMetrics/VictoriaMetrics/lib/buildinfo.Version=${version}"];
+
+  vendorHash = null;
+
+  subPackages = ["app/vmctl"];
+
+  meta = with lib; {
+    homepage = "https://github.com/VictoriaMetrics/VictoriaMetrics/tree/master/app/vmctl";
+    description = "VictoriaMetrics command-line tool";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [nullx76 viktornordling];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17e0b7313e2a3..5019e76848a6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27564,6 +27564,8 @@ with pkgs;
 
   vmagent = callPackage ../servers/monitoring/vmagent { };
 
+  vmctl = callPackage ../servers/monitoring/vmctl { };
+
   vsftpd = callPackage ../servers/ftp/vsftpd { };
 
   wallabag = callPackage ../servers/web-apps/wallabag { };

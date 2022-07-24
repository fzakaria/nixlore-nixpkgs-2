From: "Craftman7" <zezetta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] railway: init at 1.8.3
Date: Sun, 24 Jul 2022 03:06:26 +0000
Message-ID: <182653.patch.c0bcb4430b45@nixpkgs.nixlore.dev>
In-Reply-To: <182653@nixpkgs.nixlore.dev>
References: <182653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182653/commits/c0bcb4430b45d781c40611a2ba5538174041eb6f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60a93661cab3fc9632ad57a464511a68063a2606)
---
 pkgs/development/tools/railway/default.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/railway/default.nix

diff --git a/pkgs/development/tools/railway/default.nix b/pkgs/development/tools/railway/default.nix
new file mode 100644
index 000000000000..e93cf7b57dc6
--- /dev/null
+++ b/pkgs/development/tools/railway/default.nix
@@ -0,0 +1,28 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "railway";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "railwayapp";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "sha256-PAKg/8Ljcrz92M4sdKXZBe9Qa0NYwWnghzjxsCO8nhU=";
+  };
+
+  ldflags = [ "-s" "-w" ];
+
+  vendorSha256 = "sha256-nLuomuAScodgLUKzMTiygtFBnNHrqAojOySZgKLVGJY=";
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/railway
+  '';
+
+  meta = with lib; {
+    description = "Railway CLI";
+    homepage = "https://railway.app";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Crafter ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 486d59277832..afee989b86b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9734,6 +9734,8 @@ with pkgs;
 
   quilt = callPackage ../development/tools/quilt { };
 
+  railway = callPackage ../development/tools/railway { };
+
   quota = if stdenv.isLinux then linuxquota else unixtools.quota;
 
   qvge = libsForQt5.callPackage ../applications/graphics/qvge { };

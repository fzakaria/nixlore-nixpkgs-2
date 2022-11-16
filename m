From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zlint: init at 3.4.0
Date: Wed, 16 Nov 2022 18:58:17 +0000
Message-ID: <201537.patch.bff178f4ce47@nixpkgs.nixlore.dev>
In-Reply-To: <201537@nixpkgs.nixlore.dev>
References: <201537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201537/commits/bff178f4ce474c54a4c9929a69061001f2f64e92
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zlint/default.nix | 30 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/zlint/default.nix

diff --git a/pkgs/tools/security/zlint/default.nix b/pkgs/tools/security/zlint/default.nix
new file mode 100644
index 000000000000..4116e3bf7174
--- /dev/null
+++ b/pkgs/tools/security/zlint/default.nix
@@ -0,0 +1,30 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "zlint";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "zmap";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-l39GdfEKUAw5DQNjx6ZBgfGtengRlUUasm0G07kAA2A=";
+  };
+
+  modRoot = "v3";
+  vendorHash = "sha256-OiHEyMHuSiWDB/1YRvAhErb1h/rFfXXVcagcP386doc=";
+  preBuild = ''
+    # not in the go.mod
+    rm -rf cmd/genTestCerts
+  '';
+
+  # Tests rely on git and we don't have the .git dir because modRoot is in a subdir
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/zmap/zlint/";
+    license = licenses.asl20;
+    description = "X.509 Certificate Linter focused on Web PKI standards and requirements.";
+    maintainers = with maintainers; [ baloo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 753c5d237ff0..717690e335bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13279,6 +13279,8 @@ with pkgs;
 
   zkar = callPackage ../tools/security/zkar { };
 
+  zlint = callPackage ../tools/security/zlint { };
+
   zmap = callPackage ../tools/security/zmap { };
 
   zpool-iostat-viz = callPackage ../tools/filesystems/zpool-iostat-viz { };

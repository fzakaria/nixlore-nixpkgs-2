From: "oluceps" <mn1.674927211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-meta: init at 1.12.0
Date: Sat, 30 Jul 2022 08:40:35 +0000
Message-ID: <183938.patch.f83cbfe17575@nixpkgs.nixlore.dev>
In-Reply-To: <183938@nixpkgs.nixlore.dev>
References: <183938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183938/commits/f83cbfe17575aa1db39b57ab5274cadb0dc7bec2
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 ++++
 pkgs/tools/networking/clash-meta/default.nix | 36 ++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/networking/clash-meta/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de936cdc9c1b..5efa8bb04428 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9626,6 +9626,12 @@
     githubId = 1237862;
     name = "Ollie Bunting";
   };
+  oluceps = {
+    name = "oluceps";
+    email = "mn1.674927211@gmail.com";
+    github = "oluceps";
+    githubId = 466340;
+  };
   olynch = {
     email = "owen@olynch.me";
     github = "olynch";
diff --git a/pkgs/tools/networking/clash-meta/default.nix b/pkgs/tools/networking/clash-meta/default.nix
new file mode 100644
index 000000000000..f5bbbea78834
--- /dev/null
+++ b/pkgs/tools/networking/clash-meta/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "clash-meta";
+  version = "1.12.0";
+
+  src = fetchFromGitHub {
+    owner = "MetaCubeX";
+    repo = "Clash.Meta";
+    rev = "v${version}";
+    sha256 = "sha256-Im+vn3uLSAOq6dDe39g3y/mBqybaK2aG4XJnBp3IuUs=";
+  };
+
+  vendorSha256 = "sha256-U74HCUSZv7sYVp1G8Xokp8tvUGVQXhfp5plcW4G7/ww=";
+
+  # Do not build testing suit
+  excludedPackages = ["./test"];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Dreamacro/clash/constant.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Another Clash Kernel";
+    homepage = "https://github.com/MetaCubeX/Clash.Meta";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [oluceps];
+  };
+}

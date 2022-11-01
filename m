From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granted: init at 0.4.0
Date: Tue, 01 Nov 2022 15:23:16 +0000
Message-ID: <198995.patch.bdb792e19f27@nixpkgs.nixlore.dev>
In-Reply-To: <198995@nixpkgs.nixlore.dev>
References: <198995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198995/commits/bdb792e19f27a34339b968db278fb503edb555b7
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/granted/default.nix | 33 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/admin/granted/default.nix

diff --git a/pkgs/tools/admin/granted/default.nix b/pkgs/tools/admin/granted/default.nix
new file mode 100644
index 000000000000..3ea69a065d26
--- /dev/null
+++ b/pkgs/tools/admin/granted/default.nix
@@ -0,0 +1,33 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, makeWrapper
+, xdg-utils
+}:
+buildGoModule rec {
+  pname = "granted";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "common-fate";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-5NEwd1SN+SwKMhbcgVBYbYsF1+H+xWx5zLl91eD9Ig8=";
+  };
+  vendorSha256 = "sha256-jO26atvv/PXvmx6wxpYaBtQREIi3b9Ne31RCG1b2b00=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/granted \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/common-fate/granted";
+    description = "The easiest way to access your cloud.";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ymatsiuk ];
+    mainProgram = "granted";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f71a8d7a6ff2..103b8f5bacb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2671,6 +2671,8 @@ with pkgs;
     inherit (darwin) cctools;
   };
 
+  granted = callPackage ../tools/admin/granted { };
+
   hakrawler = callPackage ../tools/security/hakrawler { };
 
   harvid = callPackage ../tools/video/harvid { };

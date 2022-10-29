From: "Bruno Paulin" <brunopaulin@bpaulin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-get: init at version 0.5.0
Date: Sat, 29 Oct 2022 06:59:34 +0000
Message-ID: <198411.patch.0ee523cf5675@nixpkgs.nixlore.dev>
In-Reply-To: <198411@nixpkgs.nixlore.dev>
References: <198411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198411/commits/0ee523cf5675152aab7e2f70fb28c51ed45569ef
X-GitHub-Login: bpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-get/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-get/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-get/default.nix b/pkgs/applications/version-management/git-and-tools/git-get/default.nix
new file mode 100644
index 000000000000..0a03acbfad58
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-get/default.nix
@@ -0,0 +1,44 @@
+{ lib, fetchFromGitHub, buildGoModule, pkgs }:
+
+buildGoModule rec{
+  pname = "git-get";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "grdl";
+    repo = "git-get";
+    rev = "v${version}";
+    sha256 = "BantFytvr+grCZjUME9Hm3k+8c+NcNYnKuagrUrQOww=";
+  };
+  vendorSha256 = "C+XOjMDMFneKJNeBh0KWPx8yM7XiiIpTlc2daSfhZhY=";
+
+  doCheck = true;
+  checkInputs = [ pkgs.git ];
+  preCheck = ''
+    export HOME=`mktemp -d`
+    git config --global user.email "user@example.com"
+    git config --global user.user "user"
+    # this test tries to access /root
+    rm pkg/git/finder_test.go
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X git-get/pkg/cfg.version=${version}"
+    "-X git-get/pkg/cfg.commit=bdfb8db73ebff9f43f4d2b34bae65d7d041cd92d"
+    "-X git-get/pkg/cfg.date=2022-10-28"
+  ];
+
+  postInstall = ''
+    mv $out/bin/list $out/bin/git-list
+    mv $out/bin/get $out/bin/git-get
+  '';
+
+  meta = with lib; {
+    description = "A better way to clone, organize and manage multiple git repositories";
+    homepage = "https://github.com/grdl/git-get";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bpaulin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b113c58f381c..29a469d11c9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7009,6 +7009,8 @@ with pkgs;
 
   git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
 
+  git-get = callPackage ../applications/version-management/git-and-tools/git-get { };
+
   git-gone = callPackage ../applications/version-management/git-and-tools/git-gone {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

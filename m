From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zk: init at 0.7.0
Date: Tue, 26 Oct 2021 13:53:35 +0000
Message-ID: <143018.patch.4169af6fce14@nixpkgs.nixlore.dev>
In-Reply-To: <143018@nixpkgs.nixlore.dev>
References: <143018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143018/commits/4169af6fce144dece324bc2e8aadb6fa2cbec5ab
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zk/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 +++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/office/zk/default.nix

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
new file mode 100644
index 000000000000..630f35ab4f52
--- /dev/null
+++ b/pkgs/applications/office/zk/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, buildGoModule, icu }:
+
+buildGoModule rec {
+  pname = "zk";
+  version = "0.7.0";
+
+  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";
+
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "mickael-menu";
+    repo = "zk";
+    rev = "v${version}";
+    sha256 = "sha256-C3/V4v8lH4F3S51egEw5d51AI0n5xzBQjwhrI64FEGA=";
+  };
+
+  buildInputs = [ icu ];
+
+  CGO_ENABLED = 1;
+
+  preBuild = ''buildFlagsArray+=("-tags" "fts5 icu")'';
+
+  ldflags = [ "-X=main.Build=${version}" "-X=main.Build=${version}" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ pinpox ];
+    license = licenses.gpl3;
+    description = "A zettelkasten plain text note-taking assistant";
+    homepage = "https://github.com/mickael-menu/zk";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9933bfc4af47..54d4c332619f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32903,7 +32903,9 @@ with pkgs;
 
   xcfun = callPackage ../development/libraries/science/chemistry/xcfun { };
 
-  zthrottle = callPackage ../tools/misc/zthrottle { };
+  zk = callPackage ../applications/office/zk {};
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  zthrottle = callPackage ../tools/misc/zthrottle { };
 }

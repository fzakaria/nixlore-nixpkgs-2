From: "Cale Black" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulid: init at 2.1.0
Date: Fri, 07 Jul 2023 18:58:26 +0000
Message-ID: <242115.patch.9ee8382e64e0@nixpkgs.nixlore.dev>
In-Reply-To: <242115@nixpkgs.nixlore.dev>
References: <242115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242115/commits/9ee8382e64e02421c8d0af4f2d3d8a88c2b0ba4a
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ulid/default.nix | 29 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/ulid/default.nix

diff --git a/pkgs/development/tools/ulid/default.nix b/pkgs/development/tools/ulid/default.nix
new file mode 100644
index 000000000000..c7da74863c32
--- /dev/null
+++ b/pkgs/development/tools/ulid/default.nix
@@ -0,0 +1,29 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+buildGoModule rec {
+  pname = "ulid";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "oklog";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-/oQPgcO1xKbHXutxz0WPfIduShPrfH1l+7/mj8jLst8=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  vendorSha256 = "sha256-s1YkEwFxE1zpUUCgwOAl8i6/9HB2rcGG+4kqnixTit0=";
+
+  meta = with lib; {
+    description = "A UUID compatible sortable identifier writen in Go";
+    license = licenses.asl20;
+    homepage = "https://github.com/oklog/ulid";
+    maintainers = with maintainers; [ poptart ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2ab93d3987b..2a584998abee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14222,6 +14222,8 @@ with pkgs;
     inherit (chickenPackages_4) eggDerivation fetchegg;
   };
 
+  ulid = callPackage ../development/tools/ulid { };
+
   ulogd = callPackage ../os-specific/linux/ulogd { };
 
   unar = callPackage ../tools/archivers/unar {

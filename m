From: "Serge Bazanski" <q3k@q3k.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadsfu: init at 0.14.1
Date: Fri, 17 Dec 2021 19:52:40 +0000
Message-ID: <151121.patch.62c666194e37@nixpkgs.nixlore.dev>
In-Reply-To: <151121@nixpkgs.nixlore.dev>
References: <151121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151121/commits/62c666194e378e1fd65710a6de1dc7b3004048b0
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/deadsfu/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/deadsfu/default.nix

diff --git a/pkgs/servers/deadsfu/default.nix b/pkgs/servers/deadsfu/default.nix
new file mode 100644
index 000000000000..165cdaae9ff8
--- /dev/null
+++ b/pkgs/servers/deadsfu/default.nix
@@ -0,0 +1,28 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "deadsfu";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "x186k";
+    repo = pname;
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-LvKQCrFxzP+sM4sEqMKduvvDr/5GjWFRNvcljj9WbZA=";
+  };
+
+  vendorSha256 = "sha256-aItx31AcLP8cmim1UQO6Gmm14YIT4mZQBM3Qmo9Y8zE=";
+  # Seems broken in upstream.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Dead-simple WebRTC broadcasting. From the browser, or your application. Cloud-native and scalable. ";
+    homepage = "https://deadsfu.com/";
+    maintainers = with maintainers; [ q3k ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 301afaac82ee..b012c68437e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2733,6 +2733,8 @@ with pkgs;
 
   dduper = callPackage ../tools/filesystems/dduper { };
 
+  deadsfu = callPackage ../servers/deadsfu { };
+
   dedup = callPackage ../tools/backup/dedup { };
 
   dehydrated = callPackage ../tools/admin/dehydrated { };

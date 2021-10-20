From: "Jade" <jade@witchof.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: init at 1.1.0
Date: Wed, 20 Oct 2021 14:38:07 +0000
Message-ID: <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
In-Reply-To: <142367@nixpkgs.nixlore.dev>
References: <142367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142367/commits/cc73b42c4fcfb2cc3c852aa94d85705ae86b4861
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add snowflake, a Tor pluggable transport.
---
 maintainers/maintainer-list.nix             | 10 ++++++++
 pkgs/tools/networking/snowflake/default.nix | 26 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/snowflake/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e99205e9f144..784aa4c85969 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11996,6 +11996,16 @@
     githubId = 42300264;
     name = "wishfort36";
   };
+  witchof0x20 = {
+   name = "Jade";
+   email = "jade@witchof.space";
+   github = "witchof0x20";
+   githubId = 36118348;
+   keys = [{
+     longkeyid = "rsa4096/0x80A1F76FC9F954AE";
+     fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE";
+   }];
+  };
   wizeman = {
     email = "rcorreia@wizy.org";
     github = "wizeman";
diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
new file mode 100644
index 000000000000..ba0c6b4829a4
--- /dev/null
+++ b/pkgs/tools/networking/snowflake/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchgit, buildGoModule }:
+
+buildGoModule rec {
+  pname = "snowflake";
+  version = "1.1.0";
+
+  src = fetchgit {
+    url = "https://git.torproject.org/pluggable-transports/snowflake.git";
+    rev = "v${version}";
+    sha256 = "0d5ddhg2p0mbcj1cmklwn04za2x1khxgm5x9qlsg1ywkn6ngnxad";
+  };
+
+  vendorSha256 = "15nzqibrymbbn6cwz3267jxk60xr5f6v3akwplhjzcc16bgrcx57";
+
+  meta = with lib; {
+    description = "A pluggable transport proxy";
+    homepage = "https://snowflake.torproject.org";
+    maintainers = with maintainers; [ witchof0x20 ];
+    license = with lib.licenses; [
+      # common/nat/nat.go is licensed under the Expat license
+      mit
+      # All other files are licensed under bsd3
+      licenses.bsd3
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8255d86d4b63..d8cb6f6bdd7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9255,6 +9255,8 @@ with pkgs;
 
   snort = callPackage ../applications/networking/ids/snort { };
 
+  snowflake = callPackage ../tools/networking/snowflake { };
+
   so = callPackage ../development/tools/so {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

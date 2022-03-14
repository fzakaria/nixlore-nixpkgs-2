From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtail: init at 4.0.0
Date: Mon, 14 Mar 2022 19:27:45 +0000
Message-ID: <164152.patch.298b9ae24da7@nixpkgs.nixlore.dev>
In-Reply-To: <164152@nixpkgs.nixlore.dev>
References: <164152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164152/commits/298b9ae24da750e8d65ebca5650496a2373e213d
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/dtail/default.nix | 33 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/system/dtail/default.nix

diff --git a/pkgs/tools/system/dtail/default.nix b/pkgs/tools/system/dtail/default.nix
new file mode 100644
index 000000000000..d47759b5fa9c
--- /dev/null
+++ b/pkgs/tools/system/dtail/default.nix
@@ -0,0 +1,33 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, aclSupport ? true, acl
+}:
+
+buildGoModule rec {
+  pname = "dtail";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mimecast";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dn8bcCgz3Bj7jsTS4O+RhhTh4qHXE3auRwgnomtrhvU=";
+  };
+
+  doCheck = false;
+
+  buildInputs = lib.optional aclSupport acl;
+
+  tags = lib.optional aclSupport "linuxacl";
+
+  vendorSha256 = "sha256-egHNBnFwHIRmdr10GYyGNR9EfD8Xwiq4JZFOPJKF0NQ=";
+
+  meta = with lib; {
+    description = "A distribuited tool for tailing, and grepping logs";
+    homepage = "https://github.com/mimecast/dtail";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ heph2 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80e691c7f9ba..f15224adf8bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2971,6 +2971,8 @@ with pkgs;
 
   dsvpn = callPackage ../applications/networking/dsvpn { };
 
+  dtail = callPackage ../tools/system/dtail { };
+
   dtools = callPackage ../development/tools/dtools { };
 
   dtrx = callPackage ../tools/compression/dtrx { };

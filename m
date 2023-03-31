From: "Adam Mertzenich" <adam+git@mertzeni.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dra init at unstable-2022-08-13
Date: Fri, 31 Mar 2023 08:45:53 +0000
Message-ID: <224041.patch.61fc6e29abe2@nixpkgs.nixlore.dev>
In-Reply-To: <224041@nixpkgs.nixlore.dev>
References: <224041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224041/commits/61fc6e29abe2081f5098b9990ace14b242f3aa1f
X-GitHub-Login: Mertzenich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dra/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/misc/dra/default.nix

diff --git a/pkgs/applications/misc/dra/default.nix b/pkgs/applications/misc/dra/default.nix
new file mode 100644
index 000000000000..c0f0fcc6f0e1
--- /dev/null
+++ b/pkgs/applications/misc/dra/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "dra";
+  version = "unstable-2022-08-13";
+
+  src = fetchFromGitHub {
+    owner = "eastrocky";
+    repo = pname;
+    rev = "9913d33ed811c24da5cb0a4221adde42edf6c174";
+    sha256 = "ecO268N6Ld60RZdwF6ZlDBf0yJHTqCDE9y5DySwBPJI=";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = "Douay-Rheims 1899 American Edition Bible on the Command Line";
+    homepage = "https://github.com/eastrocky/dra";
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.mertzenich ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ce8460f0cf6..b73bf082fc39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -504,6 +504,8 @@ with pkgs;
 
   deadnix = callPackage ../development/tools/deadnix { };
 
+  dra = callPackage ../applications/misc/dra { };
+
   dsq = callPackage ../tools/misc/dsq { };
 
   dtv-scan-tables = callPackage ../data/misc/dtv-scan-tables { };

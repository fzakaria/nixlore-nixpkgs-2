From: "Nicolas Martin" <penguwin@penguwin.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knoxite: init at 2020-06-15
Date: Thu, 09 Jul 2020 20:07:09 +0000
Message-ID: <92809.patch.2ce877cb29fa@nixpkgs.nixlore.dev>
In-Reply-To: <92809@nixpkgs.nixlore.dev>
References: <92809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92809/commits/2ce877cb29fa6e953ca04e03fca1770f50ecca3f
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/tools/backup/knoxite/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/backup/knoxite/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5cd163cb14e..6a57609cdcc0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6154,6 +6154,12 @@
     githubId = 8641;
     name = "Pierre Carrier";
   };
+  penguwin = {
+    email = "penguwin@penguwin.eu";
+    github = "penguwin";
+    githubId = 13225611;
+    name = "Nicolas Martin";
+  };
   periklis = {
     email = "theopompos@gmail.com";
     github = "periklis";
diff --git a/pkgs/tools/backup/knoxite/default.nix b/pkgs/tools/backup/knoxite/default.nix
new file mode 100644
index 000000000000..9e61b54ce9ed
--- /dev/null
+++ b/pkgs/tools/backup/knoxite/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "knoxite";
+  version = "unstable-2020-06-15";
+
+  src = fetchFromGitHub {
+    owner = "knoxite";
+    repo = pname;
+    rev = "bfdf2fab2325fb2e7521fdf32bbb6edbab4c9896";
+    sha256 = "0fn0rw7xs1q3ybdcbnwwk61wn326n64085gv6qyrn0267vjrnhwj";
+  };
+
+  vendorSha256 = "0cwz0ml384zyq85rln8yi8ymdbc6xb7zy3r2yg135js6r3jjripf";
+
+  meta = with stdenv.lib; {
+    description     = "A secure data storage and backup system";
+    homepage        = "https://www.knoxite.com";
+    license         = licenses.agpl3;
+    maintainers     = [ maintainers.penguwin ];
+    platforms       = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5eb8d0c45edf..36c7a82b41b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4633,6 +4633,8 @@ in
 
   knockknock = callPackage ../tools/security/knockknock { };
 
+  knoxite = callPackage ../tools/backup/knoxite { };
+
   kore = callPackage ../development/web/kore { };
 
   krakenx = callPackage ../tools/system/krakenx { };

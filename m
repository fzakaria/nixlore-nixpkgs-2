From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daedalus: init at 4.5.2
Date: Thu, 02 Dec 2021 23:02:27 +0000
Message-ID: <148354.patch.a6e2b4baf083@nixpkgs.nixlore.dev>
In-Reply-To: <148354@nixpkgs.nixlore.dev>
References: <148354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148354/commits/a6e2b4baf083332b549d597e733d48b784fe84a4
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/daedalus/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                    | 2 ++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/applications/blockchains/daedalus/default.nix

diff --git a/pkgs/applications/blockchains/daedalus/default.nix b/pkgs/applications/blockchains/daedalus/default.nix
new file mode 100644
index 000000000000..c14fd1d9079c
--- /dev/null
+++ b/pkgs/applications/blockchains/daedalus/default.nix
@@ -0,0 +1,8 @@
+{ fetchFromGitHub, lib }:
+
+(import (fetchFromGitHub {
+  owner = "input-output-hk";
+  repo = "daedalus";
+  rev = "1ae99357a794fb73e78852abc984c3e5cd37d6bf";
+  sha256 = "QBYvDDsvLnWx0mv9wCLtM0RkUEaSuGFXnimR0v+ciFI=";
+}) { }).daedalus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e5df2c2c583..fb1c322f329e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2652,6 +2652,8 @@ with pkgs;
 
   dabtools = callPackage ../applications/radio/dabtools { };
 
+  daedalus = callPackage ../applications/blockchains/daedalus { };
+
   daemontools = callPackage ../tools/admin/daemontools { };
 
   dale = callPackage ../development/compilers/dale { };

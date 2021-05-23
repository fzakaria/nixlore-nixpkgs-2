From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bozohttpd: add bozohttpd-minimal target
Date: Sun, 23 May 2021 22:54:13 +0000
Message-ID: <124210.patch.f4f05481e325@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210/commits/f4f05481e325aa8d5975f11f46340ca04ff729d6
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/bozohttpd/default.nix | 15 ++++++++-------
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
index 6d403756bd28..32a21f842643 100644
--- a/pkgs/servers/http/bozohttpd/default.nix
+++ b/pkgs/servers/http/bozohttpd/default.nix
@@ -6,14 +6,15 @@
 , inetutils
 , wget
 , openssl
-, userSupport ? true
-, cgiSupport ? true
-, dirIndexSupport ? true
-, dynamicContentSupport ? true
-, sslSupport ? true
-, luaSupport ? true
+, minimal ? false
+, userSupport ? !minimal
+, cgiSupport ? !minimal
+, dirIndexSupport ? !minimal
+, dynamicContentSupport ? !minimal
+, sslSupport ? !minimal
+, luaSupport ? !minimal
 , lua
-, htpasswdSupport ? true
+, htpasswdSupport ? !minimal
 }:
 
 let inherit (lib) optional optionals;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6444216f400..a86f41e44f2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1954,6 +1954,7 @@ in
   boxfs = callPackage ../tools/filesystems/boxfs { };
 
   bozohttpd = callPackage ../servers/http/bozohttpd { };
+  bozohttpd-minimal = callPackage ../servers/http/bozohttpd { minimal = true; };
 
   bpytop = callPackage ../tools/system/bpytop { };
 

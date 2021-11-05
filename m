From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: remove redundant configureFlags
Date: Fri, 05 Nov 2021 15:11:46 +0000
Message-ID: <144756.patch.6490cd06af7c@nixpkgs.nixlore.dev>
In-Reply-To: <144756@nixpkgs.nixlore.dev>
References: <144756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144756/commits/6490cd06af7c0954c77f52ac9d8ac80750585e4c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These programs are both still built even when we don't pass the
flags.  (It appears that this was not the case when they were added to
the expression.)
---
 pkgs/os-specific/linux/util-linux/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index 7ab2489f5e8a..122623a3c374 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--localstatedir=/var"
     "--enable-write"
-    "--enable-last"
-    "--enable-mesg"
     "--disable-use-tty-group"
     "--enable-fs-paths-default=/run/wrappers/bin:/run/current-system/sw/bin:/sbin"
     "--disable-makeinstall-setuid" "--disable-makeinstall-chown"

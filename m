From: "Juuso Haavisto" <juuso@ponkila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmsbd-tools: add rundir to allow lockfile generation
Date: Mon, 10 Apr 2023 00:06:20 +0000
Message-ID: <225520.patch.457ed10f18c7@nixpkgs.nixlore.dev>
In-Reply-To: <225520@nixpkgs.nixlore.dev>
References: <225520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225520/commits/457ed10f18c77f5079cbfa49196dd52c63e011b2
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--rundir was introduced in release 3.4.6 version, and unless set, then a lockfile is attempted to be created under nix store, which fails as it's a read-only storage. As a result, the daemon cannot be started. Adding the --rundir option into configuration flags fixes this regression.
---
 pkgs/os-specific/linux/ksmbd-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ksmbd-tools/default.nix b/pkgs/os-specific/linux/ksmbd-tools/default.nix
index 56cfb8ef9c21..94e50547f4fe 100644
--- a/pkgs/os-specific/linux/ksmbd-tools/default.nix
+++ b/pkgs/os-specific/linux/ksmbd-tools/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
-  configureFlags = lib.optional withKerberos "--enable-krb5";
+  configureFlags = [ "--with-rundir=/run" ] ++ lib.optional withKerberos "--enable-krb5";
 
   meta = with lib; {
     description = "Userspace utilities for the ksmbd kernel SMB server";

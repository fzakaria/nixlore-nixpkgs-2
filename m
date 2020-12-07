From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] syntax
Date: Mon, 07 Dec 2020 17:55:42 +0000
Message-ID: <106263.patch.6d0b287364fe@nixpkgs.nixlore.dev>
In-Reply-To: <106263@nixpkgs.nixlore.dev>
References: <106263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106263/commits/6d0b287364fe50e84db0151ffc3d737843e535db
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index 317e736a54f8..7413e9cd8fa3 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   # which is done by dlopening $out/lib/security/pam_foo.so
   # $out/etc was also missed: pam_env(login:session): Unable to open config file
 
-  preConfigure = 
+  preConfigure = ''
       # the unix_chkpwd binary needs to be suid to check /etc/shadow. NixOS
       # builds a suid wrapper in /run/wrappers/bin/ for unix_chkpwd, use that
       # instead of trying to use the one installed into the store.

From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nfs4.{simple,kerberos}: use a nonzero fsid
Date: Wed, 27 Sep 2023 15:43:51 +0000
Message-ID: <257663.patch.76ccd7da16dd@nixpkgs.nixlore.dev>
In-Reply-To: <257663@nixpkgs.nixlore.dev>
References: <257663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257663/commits/76ccd7da16ddf044f35c9c75e2c258746e0e04f6
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nfs/kerberos.nix | 4 ++--
 nixos/tests/nfs/simple.nix   | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
index a7d08bc628c6..937281c45e54 100644
--- a/nixos/tests/nfs/kerberos.nix
+++ b/nixos/tests/nfs/kerberos.nix
@@ -40,7 +40,7 @@ in
 
         virtualisation.fileSystems =
           { "/data" = {
-              device  = "server.nfs.test:/";
+              device  = "server.nfs.test:/data";
               fsType  = "nfs";
               options = [ "nfsvers=4" "sec=krb5p" "noauto" ];
             };
@@ -71,7 +71,7 @@ in
         services.nfs.server.createMountPoints = true;
         services.nfs.server.exports =
           ''
-            /data *(rw,no_root_squash,fsid=0,sec=krb5p)
+            /data *(rw,no_root_squash,fsid=1,sec=krb5p)
           '';
       };
   };
diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
index 026da9563bc0..032ca5b719ac 100644
--- a/nixos/tests/nfs/simple.nix
+++ b/nixos/tests/nfs/simple.nix
@@ -6,8 +6,8 @@ let
     { pkgs, ... }:
     { virtualisation.fileSystems =
         { "/data" =
-           { # nfs4 exports the export with fsid=0 as a virtual root directory
-             device = if (version == 4) then "server:/" else "server:/data";
+           {
+             device = "server:/data";
              fsType = "nfs";
              options = [ "vers=${toString version}" ];
            };
@@ -32,7 +32,7 @@ in
         { services.nfs.server.enable = true;
           services.nfs.server.exports =
             ''
-              /data 192.168.1.0/255.255.255.0(rw,no_root_squash,no_subtree_check,fsid=0)
+              /data 192.168.1.0/255.255.255.0(rw,no_root_squash,no_subtree_check,fsid=1)
             '';
           services.nfs.server.createMountPoints = true;
           networking.firewall.enable = false; # FIXME: figure out what ports need to be allowed

From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/nfs: check functionality of nfs4-acl-tools
Date: Fri, 03 Jun 2022 16:19:10 +0000
Message-ID: <176132.patch.459ef6d3c07c@nixpkgs.nixlore.dev>
In-Reply-To: <176132@nixpkgs.nixlore.dev>
References: <176132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176132/commits/459ef6d3c07ccdcdff743df8b71d4c914e09e53c
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nfs/kerberos.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
index 5684131f671b..74236110156e 100644
--- a/nixos/tests/nfs/kerberos.nix
+++ b/nixos/tests/nfs/kerberos.nix
@@ -47,6 +47,8 @@ in
               options = [ "nfsvers=4" "sec=krb5p" "noauto" ];
             };
           };
+
+        environment.systemPackages = [ pkgs.nfs4-acl-tools ];
       };
 
     server = { lib, ...}:
@@ -129,5 +131,11 @@ in
           ids = client.succeed("stat -c '%U %G' /data/alice").split()
           expected = ["alice", "users"]
           assert ids == expected, f"ids incorrect: got {ids} expected {expected}"
+
+      with subtest("ACL tools are working"):
+          client.succeed("su alice -c 'nfs4_getfacl /data/alice'")
+          client.succeed("su alice -c 'ls /data/alice'")
+          client.succeed("su alice -c 'nfs4_setfacl -a D::alice@nfs.test:r /data/alice'")
+          client.fail("su alice -c 'ls /data/alice'")
     '';
 })

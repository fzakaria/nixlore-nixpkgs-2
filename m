From: "Jeroen Leeuwestein" <jeroen@lwstn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make warning about authorizedKeys+NixOps more nuanced
Date: Wed, 19 May 2021 07:49:20 +0000
Message-ID: <123642.patch.ff0704cd458d@nixpkgs.nixlore.dev>
In-Reply-To: <123642@nixpkgs.nixlore.dev>
References: <123642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123642/commits/ff0704cd458da6b80e1527f007916d28ba5da4d1
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3cc77e4cb938..2fc84c16656c 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -38,8 +38,11 @@ let
           daemon reads in addition to the the user's authorized_keys file.
           You can combine the <literal>keys</literal> and
           <literal>keyFiles</literal> options.
-          Warning: If you are using <literal>NixOps</literal> then don't use this
-          option since it will replace the key required for deployment via ssh.
+          Warning: If you are using <literal>NixOps</literal> with
+          <literal>deployment.provisionSSHKey</literal> set to
+          <literal>true</literal> (the default) then don't use this option for
+          user root, since it will replace the key required for deployment via
+          ssh.
         '';
       };
 

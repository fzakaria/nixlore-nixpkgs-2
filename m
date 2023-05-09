From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadow: Set default encrypt method
Date: Tue, 09 May 2023 15:07:25 +0000
Message-ID: <230889.patch.a3c7dcd88dc4@nixpkgs.nixlore.dev>
In-Reply-To: <230889@nixpkgs.nixlore.dev>
References: <230889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230889/commits/a3c7dcd88dc4a185ee25cb758e89ef97d36a693d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the default for tools like chpasswd, chgpasswd and gpasswd.

Closes: #230880
---
 nixos/modules/programs/shadow.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index fab809f279a3..35267acd6bb7 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -41,6 +41,8 @@ let
       # This should be made configurable.
       #CHFN_RESTRICT frwh
 
+      # The default crypt() method, keep in sync with the PAM default
+      ENCRYPT_METHOD YESCRYPT
     '';
 
   mkSetuidRoot = source:

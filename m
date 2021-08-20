From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test: some test fixes in succession of #125992
Date: Fri, 20 Aug 2021 18:20:23 +0000
Message-ID: <134984.patch.bd2cfa771e0b@nixpkgs.nixlore.dev>
In-Reply-To: <134984@nixpkgs.nixlore.dev>
References: <134984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134984/commits/bd2cfa771e0b31b3749e5caba0ef93feadc19f39
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/ec2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
index 52d0310ac722..64b0a91ac1f7 100644
--- a/nixos/tests/common/ec2.nix
+++ b/nixos/tests/common/ec2.nix
@@ -23,6 +23,7 @@ with pkgs.lib;
       testScript = ''
         import os
         import subprocess
+        import tempfile
 
         image_dir = os.path.join(
             os.environ.get("TMPDIR", tempfile.gettempdir()), "tmp", "vm-state-machine"

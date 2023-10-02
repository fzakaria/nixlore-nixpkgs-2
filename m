From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] nixos/tests: fix ferm under network-online dep fix
Date: Mon, 02 Oct 2023 21:57:21 +0000
Message-ID: <258680.patch.05dc4bd14605@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680/commits/05dc4bd146052188e2d40399dd5b3aa247e29625
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ferm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/ferm.nix b/nixos/tests/ferm.nix
index be43877445eb..87c67ac62347 100644
--- a/nixos/tests/ferm.nix
+++ b/nixos/tests/ferm.nix
@@ -55,6 +55,8 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     ''
       start_all()
 
+      client.systemctl("start network-online.target")
+      server.systemctl("start network-online.target")
       client.wait_for_unit("network-online.target")
       server.wait_for_unit("network-online.target")
       server.wait_for_unit("ferm.service")

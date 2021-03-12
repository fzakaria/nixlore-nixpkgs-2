From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/spike: Fix assertion
Date: Fri, 12 Mar 2021 00:17:57 +0000
Message-ID: <116010.patch.f037b2ee7462@nixpkgs.nixlore.dev>
In-Reply-To: <116010@nixpkgs.nixlore.dev>
References: <116010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116010/commits/f037b2ee74625a08c220d83c532a70d345b1d3d0
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/spike.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/spike.nix b/nixos/tests/spike.nix
index cb89df73877b..09035a156418 100644
--- a/nixos/tests/spike.nix
+++ b/nixos/tests/spike.nix
@@ -17,6 +17,6 @@ in
     ''
       machine.wait_for_unit("multi-user.target")
       output = machine.succeed("spike -m64 $(which pk) $(which hello)")
-      assert output == "Hello, world!\n"
+      assert "Hello, world!" in output
     '';
 })

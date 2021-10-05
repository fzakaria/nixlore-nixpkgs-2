From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/79] nixos/containers-next: fix test
Date: Tue, 05 Oct 2021 19:47:02 +0000
Message-ID: <140669.patch.ba4d079dacb2@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/ba4d079dacb208b8bab244c599b04a87720375d9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index ea0aef25f5c9..246007ddb234 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -330,7 +330,7 @@ in {
 
         server.wait_until_succeeds("ping -4 -c3 container1 >&2")
 
-        server.succeed("machinectl status container1 | grep '   fd' | xargs ping -c3")
+        server.succeed("machinectl status container1 | grep '   fd' | xargs -I % ping % -c3")
         server.succeed(
             "machinectl status ephemeral | grep '192.168' | cut -d: -f2 | xargs ping -c3"
         )

From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] !fixup simplify zipListsWith call
Date: Sat, 20 Mar 2021 23:01:11 +0000
Message-ID: <117073.patch.726db56d68cc@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073/commits/726db56d68cc5c017b9fe58600543825655f362e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/inspircd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/inspircd.nix b/nixos/tests/inspircd.nix
index ceeca970f5fe..f4d82054011c 100644
--- a/nixos/tests/inspircd.nix
+++ b/nixos/tests/inspircd.nix
@@ -88,6 +88,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       # to the next one.
     '' + lib.concatStrings
       (reduce
-        (a: b: lib.zipListsWith (cs: c: cs + "\n" + c) a b)
+        (lib.zipListsWith (cs: c: cs + c))
         (builtins.map clientScript clients));
 })

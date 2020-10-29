From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvkit: unbreak agate-sql
Date: Thu, 29 Oct 2020 22:22:05 +0000
Message-ID: <102107.patch.f4849faa83d3@nixpkgs.nixlore.dev>
In-Reply-To: <102107@nixpkgs.nixlore.dev>
References: <102107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102107/commits/f4849faa83d3088a86396552b69d1a21ce0b8712
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/csvkit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
index 95ef4f22b776..a68f767e4c11 100644
--- a/pkgs/tools/text/csvkit/default.nix
+++ b/pkgs/tools/text/csvkit/default.nix
@@ -27,7 +27,9 @@ python3.pkgs.buildPythonApplication rec {
         inherit (old) pname;
         inherit version;
         sha256 = "1d6rbahmdix7xi7ma2v86fpk5yi32q5dba5vama35w5mmn2pnyw7";
-      };}))
+      };
+      meta = old.meta // { broken = false; };
+    }))
     six
   ];
 

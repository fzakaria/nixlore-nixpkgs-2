From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pop
Date: Sun, 14 Mar 2021 02:57:19 +0000
Message-ID: <116275.patch.b6f292d93f25@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275/commits/b6f292d93f25db9baa3f870663cec812e2ead45f
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/pop.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/pop.nix b/lib/pop.nix
index 617d5473dd62..9c0e9a2a8350 100644
--- a/lib/pop.nix
+++ b/lib/pop.nix
@@ -126,7 +126,10 @@
   # removeNext :: X (List (NonEmptyList X)) -> (List (NonEmptyList X))
   removeNext = next: tails:
     removeEmpties (map (l:
-      if (builtins.elemAt l 0 == next)
+      # Unlike (a == b), (builtins.elem a [b]) includes pointer equality optimization,
+      # and thus avoids recursive eager evaluation of the terms for comparison purposes...
+      # but only if the two terms are the same.
+      if (builtins.elem (builtins.elemAt l 0) [ next ])
       then builtins.tail l
       else l)
     tails);

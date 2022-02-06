From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.trivial: Change comment type before concat function
Date: Sun, 06 Feb 2022 18:17:55 +0000
Message-ID: <158385.patch.349163c58fb9@nixpkgs.nixlore.dev>
In-Reply-To: <158385@nixpkgs.nixlore.dev>
References: <158385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158385/commits/349163c58fb9ae2b473ef5a44effde285d10cdb7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C-style comment was being picked up by nixdoc as a documentation comment for the function.

(cherry picked from commit 2f012d93ed89c63dd0af602ef109f4276a343167)
---
 lib/trivial.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index a389c7cdfacb..4cacac38358b 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -61,11 +61,11 @@ rec {
   pipe = val: functions:
     let reverseApply = x: f: f x;
     in builtins.foldl' reverseApply val functions;
-  /* note please don’t add a function like `compose = flip pipe`.
-     This would confuse users, because the order of the functions
-     in the list is not clear. With pipe, it’s obvious that it
-     goes first-to-last. With `compose`, not so much.
-  */
+
+  # note please don’t add a function like `compose = flip pipe`.
+  # This would confuse users, because the order of the functions
+  # in the list is not clear. With pipe, it’s obvious that it
+  # goes first-to-last. With `compose`, not so much.
 
   ## Named versions corresponding to some builtin operators.
 

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trivial.toBaseDigits: type check
Date: Fri, 11 Nov 2022 09:31:06 +0000
Message-ID: <200667.patch.343749453e4e@nixpkgs.nixlore.dev>
In-Reply-To: <200667@nixpkgs.nixlore.dev>
References: <200667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200667/commits/343749453e4e27552b67d44532c12b786c5d50f6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 5d4fad8266bc..0e02660d6b35 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -514,6 +514,8 @@ rec {
           in
             [r] ++ go q;
     in
+      assert (isInt base);
+      assert (isInt i);
       assert (base >= 2);
       assert (i >= 0);
       lib.reverseList (go i);

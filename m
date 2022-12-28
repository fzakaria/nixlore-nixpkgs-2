From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] androidenv: use is_a? instead of checking class
Date: Wed, 28 Dec 2022 18:25:39 +0000
Message-ID: <208137.patch.3f37ef2d4696@nixpkgs.nixlore.dev>
In-Reply-To: <208137@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137/commits/3f37ef2d4696087334b646e3003bcb0833a86a32
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/mkrepo.rb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
index 7d66cf69824d..b324f5aa8ee2 100644
--- a/pkgs/development/mobile/androidenv/mkrepo.rb
+++ b/pkgs/development/mobile/androidenv/mkrepo.rb
@@ -283,7 +283,7 @@ end
 
 def merge_recursively a, b
   a.merge!(b) {|key, a_item, b_item|
-    if a_item.class == Hash and b_item.class == Hash
+    if a_item.is_a?(Hash) && b_item.is_a?(Hash)
       merge_recursively(a_item, b_item)
     else
       a[key] = b_item

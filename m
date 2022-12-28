From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] androidenv: use strip! instead of strip
Date: Wed, 28 Dec 2022 18:25:40 +0000
Message-ID: <208137.patch.7962f8d6acad@nixpkgs.nixlore.dev>
In-Reply-To: <208137@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137/commits/7962f8d6acad5d578e1b05903a27b15a6ef9fc97
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/mkrepo.rb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
index b324f5aa8ee2..786545db1731 100644
--- a/pkgs/development/mobile/androidenv/mkrepo.rb
+++ b/pkgs/development/mobile/androidenv/mkrepo.rb
@@ -154,7 +154,8 @@ def normalize_license license
   license = license.dup
   license.gsub!(/([^\n])\n([^\n])/m, '\1 \2')
   license.gsub!(/ +/, ' ')
-  license.strip
+  license.strip!
+  license
 end
 
 # Gets all license texts, deduplicating them.

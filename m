From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: Fix system image download url for default type
Date: Fri, 30 Dec 2022 00:48:50 +0000
Message-ID: <208300.patch.6fd11aec999c@nixpkgs.nixlore.dev>
In-Reply-To: <208300@nixpkgs.nixlore.dev>
References: <208300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208300/commits/6fd11aec999cc694c7706be382140f06a29d396c
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/mkrepo.rb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
index 208a544c90f6..c50f73c2f92e 100644
--- a/pkgs/development/mobile/androidenv/mkrepo.rb
+++ b/pkgs/development/mobile/androidenv/mkrepo.rb
@@ -17,6 +17,9 @@ end
 
 # Returns a system image URL for a given system image name.
 def image_url value, dir
+  if dir == "default"
+    dir = "android"
+  end
   if value && value.start_with?('http')
     value
   elsif value

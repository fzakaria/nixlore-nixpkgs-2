From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] php.extensions.tokenizer: skip check phase on v7.3
Date: Mon, 01 Jun 2020 21:25:43 +0000
Message-ID: <89329.patch.451608371d11@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/451608371d110eb9cb93b1f126a4ed61c4b828d4
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 9b19bcd69995..a24dec25c51e 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -498,7 +498,7 @@ in
       { name = "sysvsem"; }
       { name = "sysvshm"; }
       { name = "tidy"; configureFlags = [ "--with-tidy=${html-tidy}" ]; doCheck = false; }
-      { name = "tokenizer"; }
+      { name = "tokenizer"; doCheck = !(lib.versionOlder php.version "7.4"); }
       { name = "wddx";
         buildInputs = [ libxml2 ];
         internalDeps = [ php.extensions.session ];

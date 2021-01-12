From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: make nokogiri use pkg-config
Date: Tue, 12 Jan 2021 03:47:30 +0000
Message-ID: <109076.patch.7fb691b24f3f@nixpkgs.nixlore.dev>
In-Reply-To: <109076@nixpkgs.nixlore.dev>
References: <109076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109076/commits/7fb691b24f3fa345a228f901136a2fd7bd338551
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix           | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index ba2bb33b5a64..84c945283066 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -390,16 +390,15 @@ in
   };
 
   nokogiri = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [
+      zlib
+      libxml2
+      libxslt
+    ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
     buildFlags = [
       "--use-system-libraries"
-      "--with-zlib-dir=${zlib.dev}"
-      "--with-xml2-lib=${libxml2.out}/lib"
-      "--with-xml2-include=${libxml2.dev}/include/libxml2"
-      "--with-xslt-lib=${libxslt.out}/lib"
-      "--with-xslt-include=${libxslt.dev}/include"
-      "--with-exslt-lib=${libxslt.out}/lib"
-      "--with-exslt-include=${libxslt.dev}/include"
-    ] ++ lib.optional stdenv.isDarwin "--with-iconv-dir=${libiconv}";
+    ];
   };
 
   opus-ruby = attrs: {

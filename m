From: "Jonathan Knapp" <jon@coffeeandcode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.fast_excel: add initial support
Date: Thu, 05 Jan 2023 16:47:39 +0000
Message-ID: <209186.patch.6f59b0f456f9@nixpkgs.nixlore.dev>
In-Reply-To: <209186@nixpkgs.nixlore.dev>
References: <209186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209186/commits/6f59b0f456f9209110eba192226fd4f9f2bfe276
X-GitHub-Login: jonknapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Paxa/fast_excel
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index ccc4430ca83c..ca71d86db42a 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -162,6 +162,10 @@ in
     buildFlags = [ "--with-exiv2-lib=${exiv2}/lib" "--with-exiv2-include=${exiv2.dev}/include" ];
   };
 
+  fast_excel = attrs: {
+    buildInputs = [ zlib ];
+  };
+
   fog-dnsimple = attrs:
     lib.optionalAttrs (lib.versionOlder attrs.version "1.0.1") {
       postInstall = ''

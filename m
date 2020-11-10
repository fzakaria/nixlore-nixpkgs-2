From: "Shestakov, Aleksandr" <a.shestakov@itransition.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules gem-config: add exif
Date: Tue, 10 Nov 2020 19:47:19 +0000
Message-ID: <103337.patch.3f3d582dd0b6@nixpkgs.nixlore.dev>
In-Reply-To: <103337@nixpkgs.nixlore.dev>
References: <103337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103337/commits/3f3d582dd0b6018bde81140e2b8792d8f6391314
X-GitHub-Login: maksar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 9ccc369429df..38150a1b4145 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -179,6 +179,10 @@ in
     buildInputs = [ openssl ];
   };
 
+  exif = attrs: {
+    buildFlags = [ "--with-exif-dir=${libexif}" ];
+  };
+
   ffi = attrs: {
     nativeBuildInputs = [ pkgconfig ];
     buildInputs = [ libffi ];

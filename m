From: "Joe Neeman" <joeneeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonManylinuxPackages: add libz and expat
Date: Wed, 19 Oct 2022 19:40:03 +0000
Message-ID: <196802.patch.38d66c2984b5@nixpkgs.nixlore.dev>
In-Reply-To: <196802@nixpkgs.nixlore.dev>
References: <196802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196802/commits/38d66c2984b5efcf0e7be2e69c295f8a2088e3e6
X-GitHub-Login: jneem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These libs aren't mentioned in PEP 513, but auditwheel allows them
(https://github.com/pypa/auditwheel/issues/152) and so built wheels
may depend on them.
---
 pkgs/development/interpreters/python/manylinux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/manylinux/default.nix b/pkgs/development/interpreters/python/manylinux/default.nix
index a44ead23752b..20f6ffe1b99b 100644
--- a/pkgs/development/interpreters/python/manylinux/default.nix
+++ b/pkgs/development/interpreters/python/manylinux/default.nix
@@ -56,6 +56,8 @@ let
     "libgobject-2.0.so.0" = glib;
     "libgthread-2.0.so.0" = glib;
     "libglib-2.0.so.0" = glib;
+    "libz.so.1" = zlib;
+    "libexpat.so.1" = expat;
     });
 
   # https://www.python.org/dev/peps/pep-0571/

From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: disable parallel building on darwin
Date: Sun, 23 Jul 2023 17:45:47 +0000
Message-ID: <245066.patch.3c331fa220b3@nixpkgs.nixlore.dev>
In-Reply-To: <245066@nixpkgs.nixlore.dev>
References: <245066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245066/commits/3c331fa220b3682fa45e5ed444506b10b7f07195
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 00b4a707ed08..e5446de1d5a7 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -90,7 +90,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional interactive readline;
 
-  enableParallelBuilding = true;
+  # parallel building on darwin can result in
+  # libintl.h not being put in place early enough
+  enableParallelBuilding = !stdenv.isDarwin;
 
   makeFlags = lib.optionals stdenv.hostPlatform.isCygwin [
     "LOCAL_LDFLAGS=-Wl,--export-all,--out-implib,libbash.dll.a"

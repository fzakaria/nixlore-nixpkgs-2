From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyunbound: inherit patches from unbound if present
Date: Sat, 06 Aug 2022 16:30:12 +0000
Message-ID: <185429.patch.9d8e6c29d2fb@nixpkgs.nixlore.dev>
In-Reply-To: <185429@nixpkgs.nixlore.dev>
References: <185429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185429/commits/9d8e6c29d2fb517e05d5b14f3c758f8e59e66356
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/python.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
index 067f5d2b417b..94f2374d904d 100644
--- a/pkgs/tools/networking/unbound/python.nix
+++ b/pkgs/tools/networking/unbound/python.nix
@@ -6,6 +6,7 @@ in
 stdenv.mkDerivation rec {
   pname = "pyunbound";
   inherit (unbound) version src;
+  patches = unbound.patches or null;
 
   nativeBuildInputs = [ swig ];
 

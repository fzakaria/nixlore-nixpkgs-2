From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udp2raw: disable address sanitization
Date: Wed, 07 Jun 2023 11:24:06 +0000
Message-ID: <236439.patch.8ae1986fa4b0@nixpkgs.nixlore.dev>
In-Reply-To: <236439@nixpkgs.nixlore.dev>
References: <236439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236439/commits/8ae1986fa4b014c22d8cb719f6bedaea5b605871
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udp2raw crashes very frequently when it's turned on. Reported upstream at
https://github.com/wangyu-/udp2raw/issues/474/.
---
 pkgs/tools/networking/udp2raw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
index 7bbba969ef1a..b6466ce0be57 100644
--- a/pkgs/tools/networking/udp2raw/default.nix
+++ b/pkgs/tools/networking/udp2raw/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     echo 'const char *gitversion = "${version}";' > git_version.h
+    # Adress sanitization crashes the application, reported upstream at https://github.com/wangyu-/udp2raw/issues/474
+    substituteInPlace CMakeLists.txt --replace "sanitize=address," "sanitize="
   '';
 
   nativeBuildInputs = [

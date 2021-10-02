From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] serd: fix cross-compilation by disabling adding cross flags
Date: Sat, 02 Oct 2021 15:45:52 +0000
Message-ID: <140292.patch.d2938964df9a@nixpkgs.nixlore.dev>
In-Reply-To: <140292@nixpkgs.nixlore.dev>
References: <140292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140292/commits/d2938964df9ab411d98ba854dc2af7faa36072f9
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The waf script from serd doesn't understand --cross-compile,
so just don't pass it to the script.
---
 pkgs/development/libraries/serd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/serd/default.nix b/pkgs/development/libraries/serd/default.nix
index b122a3121e4e..82237ef14341 100644
--- a/pkgs/development/libraries/serd/default.nix
+++ b/pkgs/development/libraries/serd/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-r/qA3ux4kh+GM15vw/GLgK7+z0JPaldV6fL6DrBxDt8=";
   };
 
+  dontAddWafCrossFlags = true;
+
   nativeBuildInputs = [ pkg-config python3 wafHook ];
 
   meta = with lib; {

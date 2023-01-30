From: "Kevin Boulain" <kevinboulain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slrn: build slrnpull
Date: Mon, 30 Jan 2023 22:47:59 +0000
Message-ID: <213665.patch.f67655f5ad33@nixpkgs.nixlore.dev>
In-Reply-To: <213665@nixpkgs.nixlore.dev>
References: <213665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213665/commits/f67655f5ad338d71257545e8a14b8592bcd26b01
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in its documentation, also build slrnpull when building
slrn:
https://github.com/jedsoft/slrn/blob/master/doc/slrnpull/SETUP
---
 pkgs/applications/networking/newsreaders/slrn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/newsreaders/slrn/default.nix b/pkgs/applications/networking/newsreaders/slrn/default.nix
index b1fb3b2054f5..b29d9f494b04 100644
--- a/pkgs/applications/networking/newsreaders/slrn/default.nix
+++ b/pkgs/applications/networking/newsreaders/slrn/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-slang=${slang.dev}"
     "--with-ssl=${openssl.dev}"
+    "--with-slrnpull"
   ];
 
   buildInputs = [ slang ncurses openssl ];

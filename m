From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] perl: check that stdenv.cc.cc is non-null
Date: Wed, 30 Dec 2020 21:38:11 +0000
Message-ID: <107995.patch.c4fd9be57101@nixpkgs.nixlore.dev>
In-Reply-To: <107995@nixpkgs.nixlore.dev>
References: <107995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107995/commits/c4fd9be571014c3a354e28f2cebfe584fcbf4206
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In native stdenv, stdenv.cc may be set, but stdenv.cc.cc is not. So we
need to verify this to avoid an evaluation error.
---
 pkgs/development/interpreters/perl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 6b7d1d4d99cc..24e8dded95c2 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -137,7 +137,7 @@ let
         substituteInPlace "$out"/lib/perl5/*/*/Config_heavy.pl \
           --replace "${libcInc}" /no-such-path \
           --replace "${
-              if stdenv.hasCC then stdenv.cc.cc else "/no-such-path"
+              if (stdenv.hasCC && (stdenv.cc.cc or null) != null) then stdenv.cc.cc else "/no-such-path"
             }" /no-such-path \
           --replace "${stdenv.cc}" /no-such-path \
           --replace "$man" /no-such-path

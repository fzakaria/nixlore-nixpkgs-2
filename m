From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll: add autoreconfHook
Date: Wed, 07 Jun 2023 17:40:38 +0000
Message-ID: <236486.patch.bf5b7ed1e5ae@nixpkgs.nixlore.dev>
In-Reply-To: <236486@nixpkgs.nixlore.dev>
References: <236486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236486/commits/bf5b7ed1e5ae920d2bf504b672bd8f154c9d13e9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although not strictly necessary, using the latest autoconf helps
with predictability.  Let's use it since it works.
---
 pkgs/applications/search/recoll/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 55d636b8651c..01a5b994fe41 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -34,6 +34,7 @@
 , zlib
 , withGui ? true
 , withPython ? with stdenv; buildPlatform.canExecute hostPlatform
+, autoreconfHook
 }:
 
 let filters = {
@@ -111,6 +112,7 @@ mkDerivation rec {
   ] ++ [
     makeWrapper
     which
+    autoreconfHook
   ];
 
   buildInputs = [

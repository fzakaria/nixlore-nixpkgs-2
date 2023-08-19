From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] lib.systems.parse: allow kernel=windows with abi=gnu
Date: Sat, 19 Aug 2023 01:19:28 +0000
Message-ID: <250073.patch.0a1b66eff25e@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/0a1b66eff25ecdf87724a98e5456c95e2751ed88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kernel=windows` is sort of a nixpkgs-ism; we parse triples
differently than gnu-config but then undo the difference when
unparsing in order to match its behavior.

However when platform objects are constructed internally they don't
have access to this hackery, so we need to permit direct
construction of gnu-config-invalid platform objects in order to
cover this case.
---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 578652ff6af5..fd8150cf6a25 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -353,7 +353,7 @@ rec {
 
     gnueabi      = { float = "soft"; inherit (gnu) kernels; };
     gnueabihf    = { float = "hard"; inherit (gnu) kernels; };
-    gnu          = { kernels = [ "freebsd12" "freebsd13" "linux" ];
+    gnu          = { kernels = [ "freebsd12" "freebsd13" "linux" "windows" ];
       assertions = [
         { assertion = platform: !platform.isAarch32;
           message = ''

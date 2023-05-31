From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] lib.systems.parse: abis.gnu: allow kernels.windows
Date: Wed, 31 May 2023 16:54:10 +0000
Message-ID: <235230.patch.30d295fc6f0c@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/30d295fc6f0c25ace82a3386bb205d46885051a8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index e9b4d139b481..8f610d5cdcf9 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -362,7 +362,7 @@ rec {
 
     gnueabi      = { float = "soft"; inherit (gnu) kernels; };
     gnueabihf    = { float = "hard"; inherit (gnu) kernels; };
-    gnu          = { kernels = [ "freebsd12" "freebsd13" "linux" ];
+    gnu          = { kernels = [ "freebsd12" "freebsd13" "linux" "windows" ];
       assertions = [
         { assertion = platform: !platform.isAarch32;
           message = ''

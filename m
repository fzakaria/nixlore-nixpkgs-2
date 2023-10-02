From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] disable check due to bin/common-tests not found
Date: Mon, 02 Oct 2023 03:54:40 +0000
Message-ID: <258516.patch.7315345b3baf@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/7315345b3baf5d9e6ae27ad504d64d84517773d7
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/duckstation/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index e056f303cb13..e61d072dd62b 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -92,7 +92,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  doCheck = true;
+  #common-tests not found as of 2023-09-30
+  doCheck = false;
   checkPhase = ''
     runHook preCheck
     bin/common-tests

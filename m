From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.examples.amd64-netbsd: add warning
Date: Thu, 15 Apr 2021 09:23:18 +0000
Message-ID: <119523.patch.80cba4415812@nixpkgs.nixlore.dev>
In-Reply-To: <119523@nixpkgs.nixlore.dev>
References: <119523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119523/commits/80cba4415812652e5e00394e995d018e133821cd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, nobody will know it's deprecated!
---
 lib/systems/examples.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 654d6f69af01..f5cba8bcd63f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -248,8 +248,7 @@ rec {
 
   # BSDs
 
-  # Deprecate
-  amd64-netbsd = x86_64-netbsd;
+  amd64-netbsd = lib.warn "The amd64-netbsd system example is deprecated. Use x86_64-netbsd instead." x86_64-netbsd;
 
   x86_64-netbsd = {
     config = "x86_64-unknown-netbsd";

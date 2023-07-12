From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] resholve-utils: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:09 +0000
Message-ID: <243023.patch.772662fe0492@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/772662fe04921cb099482fe2cc03ca4246b00c3b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve-utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index a903b674eb33..ab30f226ceb5 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -120,7 +120,7 @@ rec {
     writeTextFile {
       inherit name text;
       executable = true;
-      checkPhase = ''
+      derivationArgs.installCheckPhase = ''
          ${(phraseContextForPWD (
              phraseInvocation name (
                partialSolution // {
@@ -138,7 +138,7 @@ rec {
       inherit name text;
       executable = true;
       destination = "/bin/${name}";
-      checkPhase = ''
+      derivationArgs.installCheckPhase = ''
         ${phraseContextForOut (
             phraseInvocation name (
               partialSolution // {

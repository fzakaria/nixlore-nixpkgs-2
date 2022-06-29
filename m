From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] colima: use lima-unwrapped
Date: Wed, 29 Jun 2022 06:23:06 +0000
Message-ID: <179522.patch.a32f6cee6b2a@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/a32f6cee6b2a9d20b5ab47547c3133145dfbde21
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/colima/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 26df87bd5f11..68c7d8abd5a9 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -2,12 +2,11 @@
 , buildGo118Module
 , fetchFromGitHub
 , installShellFiles
-, lima
+, lima-unwrapped
 , makeWrapper
 , git
 , perl
 , qemu
-, gvproxy
 , openssl
 }:
 
@@ -16,10 +15,10 @@ buildGo118Module rec {
   version = "0.4.2";
 
   src = fetchFromGitHub {
-    owner = "tricktron";
+    owner = "abiosoft";
     repo = pname;
-    rev = "28099f15bb701ada2a0eecfc195b5b1638a50491";
-    sha256 = "BOb0aqSdW7LWCaJA/PVAjNtvqCRbLwdOgWOM1G5jX6k=";
+    rev = "1cfe5f21ed3769f3248945cb886b73ed3f3f816d";
+    sha256 = "kKLqapQbmwmuJ4Vfgjd9HjCVtFIdHpTORI4FSixJGaw=";
     # We need the git revision
     leaveDotGit = true;
   };
@@ -50,7 +49,7 @@ buildGo118Module rec {
 
   postInstall = ''
     wrapProgram $out/bin/colima \
-      --prefix PATH : ${lib.makeBinPath [ lima qemu gvproxy ]}
+      --prefix PATH : ${lib.makeBinPath [ lima-unwrapped qemu ]}
 
     installShellCompletion --cmd colima \
       --bash <($out/bin/colima completion bash) \

From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sublime4: Add comment
Date: Sun, 23 May 2021 14:38:41 +0000
Message-ID: <124160.patch.1cdcee0b62ba@nixpkgs.nixlore.dev>
In-Reply-To: <124160@nixpkgs.nixlore.dev>
References: <124160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124160/commits/1cdcee0b62ba61e0afa54896596a31b50d0b57c7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index 97299bef3ac4..de803eb1c894 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -68,6 +68,7 @@ in let
       done
 
       # Rewrite pkexec argument. Note that we cannot delete bytes in binary.
+      # Sublime uses it to elevate privileges for saving files the user does not own.
       sed -i -e 's,/bin/cp\x00,cp\x00\x00\x00\x00\x00\x00,g' ${primaryBinary}
 
       runHook postBuild

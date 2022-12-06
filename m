From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv: add comment explaining why the link change is required
Date: Tue, 06 Dec 2022 20:23:38 +0000
Message-ID: <204849.patch.f0946c37404b@nixpkgs.nixlore.dev>
In-Reply-To: <204849@nixpkgs.nixlore.dev>
References: <204849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204849/commits/f0946c37404bc87ed5db7a7721d8f8a2ffd9cde8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3799540f9f1aa71daf72cb326dd161194a21982f)
---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index bf5f937edcde..9a542cafa27f 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -305,6 +305,7 @@ rec {
           ln -s $i $out/bin
       done
 
+      # the emulator auto-linked from platform-tools does not find its local qemu, while this one does
       ${lib.optionalString includeEmulator ''
         rm $out/bin/emulator
         ln -s $out/libexec/android-sdk/emulator/emulator $out/bin

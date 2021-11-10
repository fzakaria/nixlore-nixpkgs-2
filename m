From: =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B?= =?utf-8?q?=E2=80=8Biy?= <sugkiy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove postPatch
Date: Wed, 10 Nov 2021 11:42:47 +0000
Message-ID: <145345.patch.7d89527001cf@nixpkgs.nixlore.dev>
In-Reply-To: <145345@nixpkgs.nixlore.dev>
References: <145345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145345/commits/7d89527001cfbda0c343cf4d88c261fa2a088b4e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kate is meant to be set the default editor after installing.
Also this makes Kwrite to be considered before Kate, so it's useless.
---
 pkgs/applications/kde/kate.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/applications/kde/kate.nix b/pkgs/applications/kde/kate.nix
index 713d7dbe830c..9a90ff88ae33 100644
--- a/pkgs/applications/kde/kate.nix
+++ b/pkgs/applications/kde/kate.nix
@@ -16,16 +16,6 @@ mkDerivation {
     maintainers = [ lib.maintainers.ttuegel ];
   };
 
-  # InitialPreference values are too high and end up making kate &
-  # kwrite defaults for anything considered text/plain. Resetting to
-  # 1, which is the default.
-  postPatch = ''
-    substituteInPlace kate/data/org.kde.kate.desktop \
-      --replace InitialPreference=9 InitialPreference=1
-    substituteInPlace kwrite/data/org.kde.kwrite.desktop \
-      --replace InitialPreference=8 InitialPreference=1
-  '';
-
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     libgit2

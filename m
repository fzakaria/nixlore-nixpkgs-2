From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types.nix: fix missing inherit
Date: Mon, 26 Oct 2020 07:54:34 +0000
Message-ID: <101743.patch.a456ccb0c817@nixpkgs.nixlore.dev>
In-Reply-To: <101743@nixpkgs.nixlore.dev>
References: <101743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101743/commits/a456ccb0c817a693e7f875e8159f0ec228a1d2d9
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there was a silent (i.e. semantic) merge conflict between PR #101139 and
PR #100456.  This commit should fix the error, which manifests as follows:

  error: undefined variable 'boolToString' at /home/kkini/src/nixpkgs/lib/types.nix:552:42
---
 lib/types.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 77f32f48ea2a..ee891f8231b6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -57,6 +57,9 @@ let
     escapeNixString
     isCoercibleToString
     ;
+  inherit (lib.trivial)
+    boolToString
+    ;
 
   inherit (lib.modules) mergeDefinitions;
   outer_types =

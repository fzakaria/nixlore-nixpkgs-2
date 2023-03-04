From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/strings: hide asciiTable
Date: Sat, 04 Mar 2023 12:27:47 +0000
Message-ID: <219488.patch.a342ebe16629@nixpkgs.nixlore.dev>
In-Reply-To: <219488@nixpkgs.nixlore.dev>
References: <219488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219488/commits/a342ebe166294285c0f0280409139b1421335e47
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's an attribute set, the lib function location generating code
tries to generate locations for each of the characters...
---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index e49ed4382240..3c3529c3285e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -4,6 +4,8 @@ let
 
 inherit (builtins) length;
 
+asciiTable = import ./ascii-table.nix;
+
 in
 
 rec {
@@ -34,8 +36,6 @@ rec {
     unsafeDiscardStringContext
     ;
 
-  asciiTable = import ./ascii-table.nix;
-
   /* Concatenate a list of strings.
 
     Type: concatStrings :: [string] -> string

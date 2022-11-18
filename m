From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/writeTextFile: set as executable before `checkPhase`
Date: Fri, 18 Nov 2022 03:32:51 +0000
Message-ID: <201721.patch.e0d95affbf76@nixpkgs.nixlore.dev>
In-Reply-To: <201721@nixpkgs.nixlore.dev>
References: <201721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201721/commits/e0d95affbf76717c2dfb24c5b90013bb03229119
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings `writeTextFile` in line with `concatTextFile` which has had
this ordering since this commit: https://github.com/NixOS/nixpkgs/commit/67320a16689b84361777f3a03c8dcc5b72a339dc#diff-cee9bb7e2319268439691163bc3cd95b6059fc41b9c2a074ef002848bdb59839L362-L365
---
 pkgs/build-support/trivial-builders.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 39c5787e3823..ff3ac9f95fef 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -137,9 +137,8 @@ rec {
           echo -n "$text" > "$target"
         fi
 
-        eval "$checkPhase"
-
         (test -n "$executable" && chmod +x "$target") || true
+        eval "$checkPhase"
       '';
 
   /*

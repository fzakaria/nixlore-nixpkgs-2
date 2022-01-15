From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: remove outdated passthrough test reference
Date: Sat, 15 Jan 2022 16:06:21 +0000
Message-ID: <155127.patch.67f0afeab917@nixpkgs.nixlore.dev>
In-Reply-To: <155127@nixpkgs.nixlore.dev>
References: <155127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155127/commits/67f0afeab917907e4cd858040f4a8347147b4d1b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4369bebd9a32658ded22b580886587cdc577a29d removed the prosody-mysql
test. We forgot to remove the associated passthru test entry in the
prosody derivation.

(cherry picked from commit 3469429c39f09f0f6b848e76a1c24770bae02d83)
---
 pkgs/servers/xmpp/prosody/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 71d021728d06..1e60f430586f 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation rec {
     communityModules = withCommunityModules;
     tests = {
       main = nixosTests.prosody;
-      mysql = nixosTests.prosodyMysql;
     };
   };
 

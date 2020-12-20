From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcetrail: fix build for python indexer
Date: Sun, 20 Dec 2020 07:17:42 +0000
Message-ID: <107240.patch.fb28f5dbc093@nixpkgs.nixlore.dev>
In-Reply-To: <107240@nixpkgs.nixlore.dev>
References: <107240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107240/commits/fb28f5dbc09355678f4c2bf109c50951d9560844
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 for the python indexer wasn't updated along with the git
revision. The current hash is for commit 0d1246b.

    ❯ nix run nixpkgs.nix-prefetch-github -c nix-prefetch-github \
        --rev 0d1246be53b37639427fe9959f748dd0fc429c8f \
        CoatiSoftware SourcetrailPythonIndexer
    {
        "owner": "CoatiSoftware",
        "repo": "SourcetrailPythonIndexer",
        "rev": "0d1246be53b37639427fe9959f748dd0fc429c8f",
        "sha256": "05hlpd3am029pv1wi6mys3q0ggp64axmg8bdf1fabl9cl9jffscq",
        "fetchSubmodules": true
---
 pkgs/development/tools/sourcetrail/python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/sourcetrail/python.nix b/pkgs/development/tools/sourcetrail/python.nix
index 113abb77d61b..ecd18c14bf30 100644
--- a/pkgs/development/tools/sourcetrail/python.nix
+++ b/pkgs/development/tools/sourcetrail/python.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "CoatiSoftware";
     repo = pname;
     rev = version;
-    sha256 = "05hlpd3am029pv1wi6mys3q0ggp64axmg8bdf1fabl9cl9jffscq";
+    sha256 = "01jaigxigq6dvfwq018gn9qw7i6p4jm0y71lqzschfv9vwf6ga45";
     fetchSubmodules = true;
   };
 

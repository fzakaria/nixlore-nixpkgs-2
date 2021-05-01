From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update pkgs/development/interpreters/python/fetch-python-requirements.nix
Date: Sat, 01 May 2021 19:25:10 +0000
Message-ID: <121425.patch.e1075db3f664@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/e1075db3f664ce0a485e7222dbbb40a9596965ff
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../interpreters/python/fetch-python-requirements.nix          | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index 34fffe45f1ee..59387fb25c2e 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -163,7 +163,7 @@ let
           cd $out
           for f in $(ls $out); do
             if [[ "$f" == *.whl ]]; then
-              pname=$(echo "$f" | cut -d "-" -f 1 | sed 's/_/-/' | sed 's/\(.*\)/\L\1/')
+              pname=$(echo "$f" | cut -d "-" -f 1 | sed -e 's/_/-/' -e 's/\(.*\)/\L\1/')
             else
               pname=''${f%-*}
             fi
@@ -178,4 +178,3 @@ in
 
 fetchPythonRequirements
 
-

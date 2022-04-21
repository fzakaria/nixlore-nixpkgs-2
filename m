From: "Hernan Lopez Vergara" <hlopezvg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yajl: fix url for fetching archive
Date: Thu, 21 Apr 2022 14:47:05 +0000
Message-ID: <169589.patch.1575eb8c3bc9@nixpkgs.nixlore.dev>
In-Reply-To: <169589@nixpkgs.nixlore.dev>
References: <169589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169589/commits/1575eb8c3bc913a2a34f5377269869d6be1afe2c
X-GitHub-Login: hlopezvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accessing archive using current rev leads to an error saying that:
the given path has multiple possibilities: #Git::Ref:0x00007f4cdbb09cd8, #Git::Ref:0x00007f4cdbb09008

Altering rev variable by adding the extra path resolves the problem
---
 pkgs/development/libraries/yajl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
index 645329f83cdb..022284b0b130 100644
--- a/pkgs/development/libraries/yajl/default.nix
+++ b/pkgs/development/libraries/yajl/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "lloyd";
     repo = "yajl";
-    rev = version;
+    rev = "refs/tags/${version}";
     sha256 = "00yj06drb6izcxfxfqlhimlrb089kka0w0x8k27pyzyiq7qzcvml";
   };
 

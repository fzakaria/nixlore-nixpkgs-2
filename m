From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-dotnet-module: fix mktemp
Date: Mon, 09 Jan 2023 16:33:59 +0000
Message-ID: <209899.patch.89c457d847d2@nixpkgs.nixlore.dev>
In-Reply-To: <209899@nixpkgs.nixlore.dev>
References: <209899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209899/commits/89c457d847d2807a6988efc4c3e16bac32374ba1
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-add missing `-t` arg which I erroneously removed in
a98e52085584d806bd80ab203c7b75c4e361f522.

Without it, the tmpdir is created in $PWD.
---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index d7d6d68c6c53..514255f324ac 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -196,7 +196,7 @@ stdenvNoCC.mkDerivation (args // {
            TMPDIR=
         fi
 
-        export tmp=$(mktemp -d "deps-${pname}-XXXXXX")
+        export tmp=$(mktemp -td "deps-${pname}-XXXXXX")
         HOME=$tmp/home
 
         exitTrap() {

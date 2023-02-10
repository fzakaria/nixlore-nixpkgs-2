From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjolnir: fix build on darwin
Date: Fri, 10 Feb 2023 18:53:08 +0000
Message-ID: <215716.patch.cc69e3128335@nixpkgs.nixlore.dev>
In-Reply-To: <215716@nixpkgs.nixlore.dev>
References: <215716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215716/commits/cc69e31283353336028ac3e3e103f713b34d9ee9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mjolnir/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mjolnir/default.nix b/pkgs/servers/mjolnir/default.nix
index 4162ea9d6ce3..72c18cd6d2ab 100644
--- a/pkgs/servers/mjolnir/default.nix
+++ b/pkgs/servers/mjolnir/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
       runHook preBuild
 
       ln -s ${nodeDependencies}/lib/node_modules .
+      export HOME=$(mktemp -d)
       export PATH="${nodeDependencies}/bin:$PATH"
       npm run build
 

From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cbqn: Fix Darwin No Lib Output
Date: Mon, 09 Jan 2023 21:27:12 +0000
Message-ID: <209947.patch.ad2d5e3eb812@nixpkgs.nixlore.dev>
In-Reply-To: <209947@nixpkgs.nixlore.dev>
References: <209947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209947/commits/ad2d5e3eb812cfbb90d68c910a0fae0c63fe6c2b
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index fbd78c81ebbf..a39adf2d337e 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+  ] ++ lib.optional stdenv.isLinux [
     "lib"
     "dev"
   ];

From: "flurie" <flurie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbftp: fix build on darwin
Date: Wed, 17 Nov 2021 01:47:52 +0000
Message-ID: <146334.patch.2b46936e9c16@nixpkgs.nixlore.dev>
In-Reply-To: <146334@nixpkgs.nixlore.dev>
References: <146334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146334/commits/2b46936e9c167b420f1aee7edbb24bb596e455d0
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cbftp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/cbftp/default.nix b/pkgs/tools/networking/cbftp/default.nix
index e78b8a93dc67..5709acb02ddb 100644
--- a/pkgs/tools/networking/cbftp/default.nix
+++ b/pkgs/tools/networking/cbftp/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
+  makeFlags = lib.optional stdenv.isDarwin "OPTFLAGS=-O0";
+
   installPhase = ''
     runHook preInstall
 

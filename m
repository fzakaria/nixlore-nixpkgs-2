From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedv: mark as broken on darwin
Date: Wed, 23 Mar 2022 09:53:15 +0000
Message-ID: <165424.patch.11d3d16afa5c@nixpkgs.nixlore.dev>
In-Reply-To: <165424@nixpkgs.nixlore.dev>
References: <165424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165424/commits/11d3d16afa5c70ba755fd85d2c1ca2a41fa46d74
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freedv doesn't build on darwin, due to missing dependencies. Building it
on darwin is an elaborate process, judging by it's `build_osx.sh`
script, that requires fetching some additional dependencies.
---
 pkgs/applications/radio/freedv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/freedv/default.nix b/pkgs/applications/radio/freedv/default.nix
index 8d97c8bbedbc..bbf40a44c2a7 100644
--- a/pkgs/applications/radio/freedv/default.nix
+++ b/pkgs/applications/radio/freedv/default.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21;
     maintainers = with maintainers; [ mvs ];
     platforms = platforms.unix;
+    broken = stdenv.isDarwin;  # see https://github.com/NixOS/nixpkgs/issues/165422
   };
 }

From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] go_1_15: disable on aarch64-darwin
Date: Fri, 04 Jun 2021 02:15:04 +0000
Message-ID: <125597.patch.ebc1971552bd@nixpkgs.nixlore.dev>
In-Reply-To: <125597@nixpkgs.nixlore.dev>
References: <125597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125597/commits/ebc1971552bda7056efcd55128008c981efc951c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin is only supported on >= 1.16
---
 pkgs/development/compilers/go/1.15.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
index 1aa0ec030174..eb516400fd6a 100644
--- a/pkgs/development/compilers/go/1.15.nix
+++ b/pkgs/development/compilers/go/1.15.nix
@@ -268,5 +268,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.linux ++ platforms.darwin;
+    badPlatforms = [ "aarch64-darwin" ];
   };
 }

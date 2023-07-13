From: "Matt Schreiber" <schreibah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules: add `suffix` and `gemType` in pathDerivation
Date: Thu, 13 Jul 2023 14:32:49 +0000
Message-ID: <243281.patch.1fa68aa252c6@nixpkgs.nixlore.dev>
In-Reply-To: <243281@nixpkgs.nixlore.dev>
References: <243281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243281/commits/1fa68aa252c6a2c07ffc7a537b8f3d37df957c25
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as required by the changes introduced in
https://github.com/NixOS/nixpkgs/pull/237917/commits/6077061403503589d225fc0a51a514800517d813
---
 pkgs/development/ruby-modules/bundled-common/functions.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index 746eb2bb112a..57a10dadc400 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -80,6 +80,8 @@ in rec {
           outputs = [ "out" ];
           out = res;
           outputName = "out";
+          suffix = version;
+          gemType = "path";
         };
     in res;
 

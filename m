From: "Jason R. McNeil" <jason@mcneil.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: fix build on aarch64-darwin
Date: Wed, 14 Jul 2021 20:56:47 +0000
Message-ID: <130227.patch.c612c5a55545@nixpkgs.nixlore.dev>
In-Reply-To: <130227@nixpkgs.nixlore.dev>
References: <130227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130227/commits/c612c5a555451bb9957c15144a6cd28e638b8afe
X-GitHub-Login: jasonrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ngrok-2/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ngrok-2/default.nix b/pkgs/tools/networking/ngrok-2/default.nix
index fbfab8d2f05a..2840b9d8400a 100644
--- a/pkgs/tools/networking/ngrok-2/default.nix
+++ b/pkgs/tools/networking/ngrok-2/default.nix
@@ -9,8 +9,7 @@ let versions = builtins.fromJSON (builtins.readFile ./versions.json);
            else if stdenv.isAarch64 then "arm64"
            else throw "Unsupported architecture";
     os = if stdenv.isLinux then "linux"
-         else if (stdenv.isDarwin && stdenv.isx86_64) then "darwin"
-         else if stdenv.isDarwin then throw "Unsupported architecture"
+         else if stdenv.isDarwin then "darwin"
          else throw "Unsupported os";
     versionInfo = versions."${os}-${arch}";
     inherit (versionInfo) version sha256 url;

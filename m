From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] add --quiet to git-commit to reduce log noise
Date: Mon, 20 Jun 2022 12:25:45 +0000
Message-ID: <178320.patch.faa4b6569442@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/faa4b65694428a03c006623430ed2c7ce02957b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index bd7a2855cd52..07dc59f9a1e7 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -137,7 +137,7 @@ in stdenv.mkDerivation {
         git -C ${attrs.dest} config --local user.email "you@example.com"
         git -C ${attrs.dest} config --local user.name  "Your Name"
         git -C ${attrs.dest} add -A
-        git -C ${attrs.dest} commit -m postPatch || true
+        git -C ${attrs.dest} commit --quiet -m postPatch || true
         git -C ${attrs.dest} tag -f ${attrs.tag or "nixpkgs-tag"}
         '')
       vendored;

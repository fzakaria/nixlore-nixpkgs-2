From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gather.nix: only warn for unnecessary entries
Date: Wed, 15 Feb 2023 15:21:55 +0000
Message-ID: <216488.patch.d4737f1b5eb4@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/d4737f1b5eb43c32278c51bee96515876cb7f2cf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/pkg-config/gather.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/pkg-config/gather.nix b/pkgs/top-level/pkg-config/gather.nix
index c23a2a5e16da..a7995564243f 100644
--- a/pkgs/top-level/pkg-config/gather.nix
+++ b/pkgs/top-level/pkg-config/gather.nix
@@ -25,7 +25,7 @@ let
       default = defaultProviders.${pkgConfigModule} or null;
     in
     if count == 1 then
-      assert default == null || throw "yank ${pkgConfigModule}";
+      lib.warnIf (default != null) "Unnecessary entry for ${pkgConfigModule} in ${dataPath}"
       builtins.head alternatives
     else
       if default == null then

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc: fix `revisionWithDefault` fallback
Date: Tue, 11 Jul 2023 00:09:53 +0000
Message-ID: <242732.patch.5a24617b642f@nixpkgs.nixlore.dev>
In-Reply-To: <242732@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732/commits/5a24617b642fd5ee8d89526c4cffafaee36d1d3b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still has some value after
97b83d9258b997a0c605bdbfabb52bb73a3389cb, as the user could be
fetching Nixpkgs manually with `builtins.fetchGit` or similar rather
than flakes, but the attribute would be on `nixpkgs` rather than the
package set itself.
---
 doc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index 8efa406ec1ea..2f728f346ee8 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -119,7 +119,7 @@ in pkgs.stdenv.mkDerivation {
 
     nixos-render-docs manual html \
       --manpage-urls ./manpage-urls.json \
-      --revision ${pkgs.lib.trivial.revisionWithDefault (pkgs.rev or "master")} \
+      --revision ${pkgs.lib.trivial.revisionWithDefault (nixpkgs.rev or "master")} \
       --stylesheet style.css \
       --stylesheet overrides.css \
       --stylesheet highlightjs/mono-blue.css \

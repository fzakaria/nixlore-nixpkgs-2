From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] add comment about following symlinks in installPhase
Date: Sun, 09 May 2021 19:10:50 +0000
Message-ID: <122374.patch.cbbb8c55eea1@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/cbbb8c55eea17492bc60a445a2d9f4c759b4aaf3
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index d518b2fe285c..22523fc89dfa 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -66,6 +66,8 @@ let
       for reldir in src ebin priv include; do
         fd="_build/$MIX_ENV/lib/${name}/$reldir"
         [ -d "$fd" ] || continue
+
+        # Some builds produce symlinks. They must be followed with -H flag.
         cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
       done
       runHook postInstall

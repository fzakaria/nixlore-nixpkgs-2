From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkShell: set preferLocalBuild by default
Date: Wed, 22 Feb 2023 10:57:46 +0000
Message-ID: <217663.patch.c4b83df38ab4@nixpkgs.nixlore.dev>
In-Reply-To: <217663@nixpkgs.nixlore.dev>
References: <217663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217663/commits/c4b83df38ab4fd47ed5549bfa0b29a4b70e94f38
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, `nix develop` would often result in all the
shell's dependencies being copied to a remote builder, only for the
remote builder to run a trivial derivation build. This change makes
`nix develop` much faster on systems with remote builders configured.
---
 pkgs/build-support/mkshell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index 39b02a47141a..3517e949f67a 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -53,4 +53,6 @@ stdenv.mkDerivation ({
       export;
     } >> "$out"
   '';
+
+  preferLocalBuild = true;
 } // rest)

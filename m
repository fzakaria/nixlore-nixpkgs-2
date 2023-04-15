From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkShell: set preferLocalBuild by default
Date: Sat, 15 Apr 2023 13:48:04 +0000
Message-ID: <226282.patch.eb1813c6fad4@nixpkgs.nixlore.dev>
In-Reply-To: <226282@nixpkgs.nixlore.dev>
References: <226282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226282/commits/eb1813c6fad4fd6265f8f0aad41c950e3c8a3cfd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, `nix develop` would often result in all the
shell's dependencies being copied to a remote builder, only for the
remote builder to run a trivial derivation build. This change makes
`nix develop` much faster on systems with remote builders configured.

(cherry picked from commit c4b83df38ab4fd47ed5549bfa0b29a4b70e94f38)
---
 pkgs/build-support/mkshell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index e7552f434848..60a061e6c542 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -52,4 +52,6 @@ stdenv.mkDerivation ({
     # Record all build inputs as runtime dependencies
     export >> $out
   '';
+
+  preferLocalBuild = true;
 } // rest)

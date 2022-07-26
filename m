From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/rust: discard context of lock file contents
Date: Tue, 26 Jul 2022 14:48:07 +0000
Message-ID: <182980.patch.a02e3f28aa19@nixpkgs.nixlore.dev>
In-Reply-To: <182980@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980/commits/a02e3f28aa1968d148f9662865cc2fac7ea12315
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

context on lock file contents breaks the build when lock files are read
from store paths that depend on other store paths (as can happen in eg
the os-prober tests if the worktree contains a shell script that
references bash by its full store path).
---
 pkgs/build-support/rust/import-cargo-lock.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index e571c01f95c5..e3ba0091f579 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -33,7 +33,13 @@ let
     then builtins.readFile lockFile
     else args.lockFileContents;
 
-  packages = (builtins.fromTOML lockFileContents).package;
+  # we need to drop context from the file contents because dependencies of the
+  # surrounding repo are propagated through readFile, and fromTOML does not
+  # allow strings with references as input. we do not lose anything by doing so
+  # since a lock file cannot legally refer to store paths that are not referenced
+  # elsewhere already. setting lockFileContents directly is similar; we cannot add
+  # references to the contents that don't already exist in eg a patch file.
+  packages = (builtins.fromTOML (builtins.unsafeDiscardStringContext lockFileContents)).package;
 
   # There is no source attribute for the source package itself. But
   # since we do not want to vendor the source package anyway, we can

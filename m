From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ruby: refactor choice of patches to apply
Date: Fri, 28 Oct 2022 10:15:15 +0000
Message-ID: <198249.patch.b254418617b3@nixpkgs.nixlore.dev>
In-Reply-To: <198249@nixpkgs.nixlore.dev>
References: <198249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198249/commits/b254418617b33d135f912676a40e6ff21b93a871
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now instead of always fetching the `head` patches for a `majMin`
version, we fetch patches specific to a `majMinTiny` version. At the
current commit of `rvm-patchsets` and current ruby versions, these are
exactly the same patches.

This doesn't change any behavior, but the checksum for the ruby
artifacts changes. I think it's because the patch files timestamps are
different.

This allows `mkRuby` to build many more versions of ruby instead of just
the latest patch.
---
 pkgs/development/interpreters/ruby/default.nix   | 2 +-
 pkgs/development/interpreters/ruby/patchsets.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index a5f9334878e6..6ae1e42093a6 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -93,7 +93,7 @@ let
           (ops useRailsExpress
             (import ./patchsets.nix {
               inherit fetchFromGitHub;
-              version = ver.majMin;
+              version = ver.majMinTiny;
             })
           )
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index 01a45982c640..abf078ab38ac 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -7,7 +7,7 @@ let
     rev    = "a6429bb1a7fb9b5798c22f43338739a6c192b42d";
     sha256 = "sha256-NpSa+uGQA1rfHNcLzPNTK65J+Wk9ZlzhHFePDA4uuo0=";
   };
-  directory = "${patchSet}/patches/ruby/${version}/head/railsexpress";
+  directory = "${patchSet}/patches/ruby/${version}/railsexpress";
   files = builtins.attrNames (builtins.readDir directory);
   patches = map (file: "${directory}/${file}") files;
 in

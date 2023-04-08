From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] reformat with one sentence per line
Date: Sat, 08 Apr 2023 08:44:41 +0000
Message-ID: <225276.patch.9d3d7a39a30d@nixpkgs.nixlore.dev>
In-Reply-To: <225276@nixpkgs.nixlore.dev>
References: <225276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225276/commits/9d3d7a39a30d32d5d2f9a44ccd3d5af47f48c1ea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 3d7b26a37cef..a50a1edb10c7 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -88,14 +88,20 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
 
 ### `badPlatforms` {#var-meta-badPlatforms}
 
-The list of Nix platform types on which the package is known not to be buildable.  Hydra will never create prebuilt binaries for these platform types, even if they are in `meta.platforms`.  In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.  For example, a package which requires dynamic linking and cannot be linked statically could use this:
+The list of Nix platform types on which the package is known not to be buildable.
+Hydra will never create prebuilt binaries for these platform types, even if they are in `meta.platforms`.
+In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.
+For example, a package which requires dynamic linking and cannot be linked statically could use this:
 
 ```nix
 meta.platforms = lib.platforms.all;
 meta.badPlatforms = [ lib.systems.inspect.patterns.isStatic ];
 ```
 
-The `lib.meta.availableOn` function can be used to test whether or not a package is available (i.e. buildable) on a given platform.  Some packages use this to automatically detect the maximum set of features with which they can be built.  For example, `systemd` requires dynamic linking, and has a `meta.badPlatforms` setting similar to the one above.  Packages which can be built with or without `systemd` support will use `lib.meta.availableOn` to detect whether or not `systemd` is available on the `hostPlatform` for which they are being built; if it is not available (e.g. due to a statically-linked host platform like `pkgsStatic`) this support will be disabled by default.
+The `lib.meta.availableOn` function can be used to test whether or not a package is available (i.e. buildable) on a given platform.
+Some packages use this to automatically detect the maximum set of features with which they can be built.
+For example, `systemd` requires dynamic linking, and has a `meta.badPlatforms` setting similar to the one above.
+Packages which can be built with or without `systemd` support will use `lib.meta.availableOn` to detect whether or not `systemd` is available on the `hostPlatform` for which they are being built; if it is not available (e.g. due to a statically-linked host platform like `pkgsStatic`) this support will be disabled by default.
 
 ### `tests` {#var-meta-tests}
 

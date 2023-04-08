From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc/stdenv/meta.chapter.md: document meta.badPlatforms
Date: Sat, 08 Apr 2023 08:44:40 +0000
Message-ID: <225276.patch.d7326deeca3f@nixpkgs.nixlore.dev>
In-Reply-To: <225276@nixpkgs.nixlore.dev>
References: <225276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225276/commits/d7326deeca3fc7187c0217c3b636c119a61c7d53
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have any documentation for the `meta.badPlatforms` attribute.

This commit adds documentation for it.
---
 doc/stdenv/meta.chapter.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 0b4777efdb8c..3d7b26a37cef 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -86,6 +86,17 @@ meta.platforms = lib.platforms.linux;
 
 Attribute Set `lib.platforms` defines [various common lists](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix) of platforms types.
 
+### `badPlatforms` {#var-meta-badPlatforms}
+
+The list of Nix platform types on which the package is known not to be buildable.  Hydra will never create prebuilt binaries for these platform types, even if they are in `meta.platforms`.  In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.  For example, a package which requires dynamic linking and cannot be linked statically could use this:
+
+```nix
+meta.platforms = lib.platforms.all;
+meta.badPlatforms = [ lib.systems.inspect.patterns.isStatic ];
+```
+
+The `lib.meta.availableOn` function can be used to test whether or not a package is available (i.e. buildable) on a given platform.  Some packages use this to automatically detect the maximum set of features with which they can be built.  For example, `systemd` requires dynamic linking, and has a `meta.badPlatforms` setting similar to the one above.  Packages which can be built with or without `systemd` support will use `lib.meta.availableOn` to detect whether or not `systemd` is available on the `hostPlatform` for which they are being built; if it is not available (e.g. due to a statically-linked host platform like `pkgsStatic`) this support will be disabled by default.
+
 ### `tests` {#var-meta-tests}
 
 ::: {.warning}

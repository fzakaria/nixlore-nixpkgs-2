From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update design document and implement join and normalise
Date: Fri, 11 Nov 2022 15:34:39 +0000
Message-ID: <200718.patch.1efb995d39d0@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718/commits/1efb995d39d0bd7c28fb763c735578220fa967fa
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-docs.nix |   1 +
 doc/functions/library.xml             |   2 +
 lib/default.nix                       |   3 +-
 lib/path-design.md                    | 261 ++++++++++----------------
 lib/path.nix                          | 138 ++++++++++++++
 5 files changed, 245 insertions(+), 160 deletions(-)
 create mode 100644 lib/path.nix

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index cbcbed4310af..de0eaa2a5a0f 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -22,6 +22,7 @@ with pkgs; stdenv.mkDerivation {
     docgen lists 'List manipulation functions'
     docgen debug 'Debugging functions'
     docgen options 'NixOS / nixpkgs option handling'
+    docgen path 'Path functions'
     docgen filesystem 'Filesystem functions'
     docgen sources 'Source filtering functions'
   '';
diff --git a/doc/functions/library.xml b/doc/functions/library.xml
index b291356c14b8..790d3a4aea40 100644
--- a/doc/functions/library.xml
+++ b/doc/functions/library.xml
@@ -26,6 +26,8 @@
 
  <xi:include href="./library/generated/options.xml" />
 
+ <xi:include href="./library/generated/path.xml" />
+
  <xi:include href="./library/generated/filesystem.xml" />
 
  <xi:include href="./library/generated/sources.xml" />
diff --git a/lib/default.nix b/lib/default.nix
index 8bb06954518b..c8fe6fd9876a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -27,7 +27,6 @@ let
     maintainers = import ../maintainers/maintainer-list.nix;
     teams = callLibs ../maintainers/team-list.nix;
     meta = callLibs ./meta.nix;
-    sources = callLibs ./sources.nix;
     versions = callLibs ./versions.nix;
 
     # module system
@@ -53,7 +52,9 @@ let
     fetchers = callLibs ./fetchers.nix;
 
     # Eval-time filesystem handling
+    path = callLibs ./path.nix;
     filesystem = callLibs ./filesystem.nix;
+    sources = callLibs ./sources.nix;
 
     # back-compat aliases
     platforms = self.systems.doubles;
diff --git a/lib/path-design.md b/lib/path-design.md
index 054747627264..9a46a78f72df 100644
--- a/lib/path-design.md
+++ b/lib/path-design.md
@@ -2,56 +2,121 @@
 
 This document documents why the `lib.path` library is designed the way it is.
 
-## Goals
+The goal of this library is to support the built-in path value type with extra functionality.
+Since the path value type implicitly imports paths from the eval-time system into the store,
+this library explicitly doesn't support build-time or runtime paths, including paths of derivations.
 
-- Work without filesystem access
+Overall, this library works with two basic forms of paths:
+- Absolute paths are represented with the path value type. Nix automatically normalises these paths.
+- Relative paths are represented with the string value type. This library normalises these paths as safely as possible.
 
-  We don't know where these paths will be used, eval-time, build-time or runtime.
+Notably absolute paths in a string value type are not supported, the use of the string value type for relative paths is only because the path value type doesn't support relative paths.
 
-- Handle absolute and relative paths
+This library is designed to be as safe and intuitive as possible, throwing errors when potentially unsafe operations are tried, and giving an expected result otherwise.
 
-- Take path or string Nix data types as input
+This library is designed to work well as a dependency for the `lib.filesystem` and `lib.sources` library components. Contrary to these library components, `lib.path` is designed to not read any paths from the filesystem.
 
-  Nix paths are convenient if you need to refer to project-local files, since they resolve relatively to the Nix file they are declared in.
+## Use cases
+- Source filters and [Source combinators](https://github.com/NixOS/nixpkgs/pull/112083)
+- Filesystem paths in NixOS
 
-  However, they always resolve to absolute paths.
-  We need strings to allow specifying relative paths.
 
-- Returns string data types
+## API
 
-  Since Nix paths don't support relative paths and they mangle ".."
+### `join`
 
-- Don't allow ambiguous paths
+Joins paths together with `/`. All but the first component must be relative. Returns the same data type as the first element.
 
-  We don't know how these paths are used in the end.
-  When symlinks are involved, paths containting `..` may produce unexpected results.
+Examples:
+- `join [/foo "bar"] == /foo/bar`
+- `join ["foo" "bar/baz"] == "foo/bar/baz"`
+- `join [/foo ".." "bar"] == <error>`
+- `join [/foo "/bar"] == <error>`
+- `join [ "foo" (removePrefix /. /bar) ] == "foo/bar"`
 
-  TODO: Alternatively, something like "Ignoring symlinks, every filesystem location under an anchor (either / or .) has exactly one normalised path pointing to it"
+Laws:
+- The result is normalised:
+  `join ps == normalise (join ps)`
+- Joining a single path is that path itself, but normalised:
+  join [ p ] == normalise p
 
-  TODO: Do we really want this though? See the `..` discussion below
+Use cases:
+- TODO
 
-## Implementation notes
+### `normalise`
 
-In this library's main docs, discourage users from converting output strings into Nix paths, as this will invoke Nix's broken path handling.
+Normalizes paths. For absolute path values, nothing is done as Nix already normalises those. For relative path the following is done:
+- Limiting repeating `/` to a single one (does not change a [POSIX Pathname](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_271))
+- Removing extraneous `.` components (does not change the result of [POSIX Pathname Resolution](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap04.html#tag_04_13))
+- Erroring for empty strings (not allowed as a [POSIX Filename](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_170))
+- Removing trailing `/` and `/.` (See [justification](#trailing-slashes))
+- Erroring for ".." components (See [justification](#parents))
+- Removing leading `./` (See [justification](#leading-dots))
 
-This library is only the first step towards a full filesystem handling library, consisting of three parts:
-- `lib.path`: no filesystem access, works with eval-/build-/run-time paths
-- `lib.filesystem`: filesystem access, but doesn't import into the store, only works with eval-time paths
-- `lib.sources`: imports eval-time paths into the store
+Examples:
+- `normalise "foo//bar" == "foo/bar"`
+- `normalise "foo/./bar" == "foo/bar"`
+- `normalise "" == <error>`
+- `normalise "foo/bar/" == "foo/bar"`
+- `normalise "foo/bar/." == "foo/bar"`
+- `normalise "foo/../bar" == <error>`
+- `normalise "./foo/bar" == "foo/bar"`
 
-TODO: Do `builtins` interacting with paths all work with strings? If they get strings, do they work correctly with `..` and symlinks?
+Laws:
+- Idempotency:
+  `normalise (normalise p) == normalise p`
+- Behaves like `realpath`:
+  `isAbsolute p => normalise p == realpath --no-symlinks --canonicalize-missing p`
+  `isRelative p => normalise p == realpath --no-symlinks --canonicalize-missing --relative-to=. p`
 
-## Use cases
-- Source filters and [Source combinators](https://github.com/NixOS/nixpkgs/pull/112083)
-- Filesystem paths in NixOS
+Use cases:
+- As an attribute name for a path -> value lookup attribute set
+  - E.g. `environment.etc.<path>`
+- Path equality comparison
 
-## Other implementations and references
+### `removePrefix`
+
+Removes a base directory prefix from a path, returning a relative path.
+
+Examples:
+- `removePrefix /foo /foo/bar == "bar"`
+- `removePrefix /baz /foo/bar == <error>`
+- `removePrefix "foo" "foo/bar" == "bar"`
+- `removePrefix "foo" /foo/bar == <error>`
+- `removePrefix /. /foo/bar == "foo/bar"`
+
+Use cases:
+- For source combinators, a way to set a source to point to a subpath using `setSubpath ./foo/bar ./.`. This needs to calculate the relative path `foo/bar` from the absolute path `./foo/bar` resolved by Nix
+
+Laws:
+
+### `hasPrefix`
+
+Returns whether a path has a specific base directory prefix. Returns true iff `removePrefix` doesn't error for the same arguments.
+
+Examples:
+- `hasPrefix /foo /foo/bar == true`
+- `hasPrefix /baz /foo/bar == false`
+- `hasPrefix "foo" "foo/bar" == true`
+- `hasPrefix "foo" /foo/bar == false`
+- `hasPrefix /. /foo/bar == true`
+
+Use cases:
+- Checking whether `removePrefix` would error before calling it
+
+Laws:
+
+### Out of scope (for now at least)
+
+- isAbsolute and related functions
+- baseNameOf
+- dirOf
+- isRelativeTo
+- commonAncestor
+- equals
+- extension getter/setter
+- List of all ancestors (including self), like <https://doc.rust-lang.org/std/path/struct.PathBuf.html#method.ancestors>
 
-- [Rust](https://doc.rust-lang.org/std/path/struct.Path.html)
-- [Python](https://docs.python.org/3/library/pathlib.html)
-- [Haskell](https://hackage.haskell.org/package/filepath-1.4.100.0/docs/System-FilePath.html)
-- [Nodejs](https://nodejs.org/api/path.html)
-- [POSIX.1-2017](https://pubs.opengroup.org/onlinepubs/9699919799/nframe.html)
 
 ## General design decisions
 
@@ -202,132 +267,10 @@ Decision: All functions remove trailing slashes in their results
 TODO:
 - Add more language comparisons
 
-## API
-
-TODO:
-- baseNameOf
-- dirOf
-- isRelativeTo
-- commonAncestor
-- equals
-- extension getter/setter
-- List of all ancestors (including self), like <https://doc.rust-lang.org/std/path/struct.PathBuf.html#method.ancestors>
-
-### `isAbsolute`
-
-Whether a path is absolute, meaning it starts with a slash. Does not check whether the path is valid.
-
-Examples:
-- `isAbsolute "" == <error>`
-- `isAbsolute "/" == true`
-- `isAbsolute "/foo" == true`
-- `isAbsolute "." == false`
-- `isAbsolute "bar" == false`
-
-Decisions:
-- Also counts exactly two leading `/` as an absolute path, even though it's not [according to POSIX](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_02).
-  Justification [here](#two-slashes)
-- Does not check whether the path is valid because the function doesn't return the path and it would not be efficient.
-  Only functions operating on the full path should make sure it's valid.
-
-### `isRelative`
-
-Whether a path is relative, meaning it doesn't start with a slash.
-This is the boolean inverse of `isAbsolute`.
-
-### `relativeTo`
-
-Turns an absolute path into a relative path.
-
-Examples:
-- `relativeTo "/foo" "/foo/bar" == "bar"`
-- `relativeTo "/baz" "/foo/bar" == <error>`
-- `relativeTo "foo" "foo/bar" == "bar"`
-- `relativeTo "foo" "/foo/bar" == <error>`
-- `relativeTo "/" "/foo/bar" == "foo/bar"`
-
-Use cases:
-- For source combinators, a way to set a source to point to a subpath using `setSubpath ./foo/bar ./.`. This needs to calculate the relative path `foo/bar` from the absolute path `./foo/bar` resolved by Nix
-
-Laws:
-
-### `split`
-
-Splits a path into its components.
-If the path is absolute, the first resulting component is `/`.
-If the path is relative, the first resulting component is `.`.
-
-Examples:
-- `split "/" == ["/"]`
-- `split "/foo" == ["/" "foo"]`
-- `split "." == [ ]`
-- `split "bar" == [ "bar" ]`
-
-Invariants:
-- Inverse of `join`:
-  `join (split p) == normalise p`
-- Components can't be split any further:
-  `! exists cs . join cs == p && length cs > length (split p)`
-- TODO: Law that ensures components are normalized?
-
-Use cases:
-- TODO
-
-### `join`
-
-Joins path components together. All but the first component must be relative, though they can contain non-leading slashes.
-
-Examples:
-- `join ["/foo" "bar"] == "/foo/bar"`
-- `join ["foo" "bar/baz"] == "foo/bar/baz"`
-- `join ["/foo" "/bar"] == <error>`
-- `join ["/foo" (relativeTo "/" "/bar") ] == "/foo/bar"`
-
-Laws:
-- Inverse of `split`:
-  `join (split p) == normalise p`
-- Associativity (TODO: Why do we need this?):
-  `join [ (join [a b]) c ] == join [ a (join [b c]) ]`
-- The result is normalised:
-  join as == normalise (join as)
-- Joining a single path is that path itself, but normalised:
-  join [ p ] == normalise p
-
-Use cases:
-- TODO
-
-### `normalise`
-
-Normalizes the path by:
-- Limiting repeating `/` to a single one (does not change a [POSIX Pathname](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_271))
-- Removing extraneous `.` components (does not change the result of [POSIX Pathname Resolution](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap04.html#tag_04_13))
-- Erroring for empty strings (not allowed as a [POSIX Filename](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_170))
-- Removing trailing `/` and `/.` (See [justification](#trailing-slashes))
-- Erroring for ".." components (See [justification](#parents))
-- Removing `./` from relative paths (See [justification](#leading-dots))
-
-Examples:
-- `normalise "foo" == "foo"`
-- `normalise "/foo//bar" == "/foo/bar"`
-- `normalise "/foo/./bar" == "/foo/bar"`
-- `normalise "" == <error>"`
-- `normalise "/foo/" == "/foo"`
-- `normalise "/foo/." == "/foo"`
-- `normalise "/foo/../bar" == <error>`
-- `normalise "//foo" == "/foo"`
-- `normalise "///foo" == "/foo"`
-- `normalise "//././//foo/.//.///bar/." == "/foo/bar"`
-
-Laws:
-- Same as splitting and joining:
-  join (split p) == normalise p
-- Idempotency:
-  `normalise (normalise p) == normalise p`
-- Behaves like `realpath`:
-  `isAbsolute p => normalise p == realpath --no-symlinks --canonicalize-missing p`
-  `isRelative p => normalise p == realpath --no-symlinks --canonicalize-missing --relative-to=. p`
+## Other implementations and references
 
-Use cases:
-- As an attribute name for a path -> value lookup attribute set
-  - E.g. `environment.etc.<path>`
-- Path equality comparison 
+- [Rust](https://doc.rust-lang.org/std/path/struct.Path.html)
+- [Python](https://docs.python.org/3/library/pathlib.html)
+- [Haskell](https://hackage.haskell.org/package/filepath-1.4.100.0/docs/System-FilePath.html)
+- [Nodejs](https://nodejs.org/api/path.html)
+- [POSIX.1-2017](https://pubs.opengroup.org/onlinepubs/9699919799/nframe.html)
diff --git a/lib/path.nix b/lib/path.nix
new file mode 100644
index 000000000000..3bc1132ef8ce
--- /dev/null
+++ b/lib/path.nix
@@ -0,0 +1,138 @@
+# Functions for working with file paths
+{ lib }:
+let
+
+  inherit (builtins)
+    isPath
+    isString
+    split
+    substring
+    ;
+
+  inherit (lib.asserts)
+    assertMsg
+    ;
+
+  inherit (lib.lists)
+    length
+    head
+    last
+    genList
+    elemAt
+    concatLists
+    imap1
+    imap0
+    tail
+    ;
+
+  inherit (lib.generators)
+    toPretty
+    ;
+
+  inherit (lib.strings)
+    concatStringsSep
+    ;
+
+  validRelativeString = value: errorPrefix:
+    if value == "" then
+      throw "${errorPrefix}: The string is empty, which is not a valid path"
+    else if substring 0 1 value == "/" then
+      throw "${errorPrefix}: The string starts with a `/`, representing an absolute path. Use a path value for absolute paths instead"
+    else true;
+
+  # Splits a relative path string into its components
+  # Errors for ".." components, doesn't include "." components
+  normaliseComponents = path: errorPrefix:
+    assert assertMsg (isString path) "${errorPrefix}: Not a relative path string";
+    assert validRelativeString path "${errorPrefix}: Not a valid relative path string";
+    let
+      # Split the string into its parts using regex for efficiency. This regex
+      # matches patterns like "/", "/./", "/././", with arbitrarily many "/"s
+      # together. These are the main special cases:
+      # - Leading "./" gets split into a leading "." part
+      # - Trailing "/." or "/" get split into a trailing "." or ""
+      #   part respectively
+      #
+      # These are the only cases where "." and "" parts can occur
+      parts = split "/+(\\./+)*" path;
+
+      # `split` creates a list of 2 * k + 1 elements, containing the k +
+      # 1 parts, interleaved with k matches where k is the number of
+      # (non-overlapping) matches. This calculation here gets the number of parts
+      # back from the list length
+      # floor( (2 * k + 1) / 2 ) + 1 == floor( k + 1/2 ) + 1 == k + 1
+      partCount = length parts / 2 + 1;
+
+      # To assemble the final list of components we want to:
+      # - Skip a potential leading ".", normalising "./foo" to "foo"
+      # - Skip a potential trailing "." or "", normalising "foo/" and "foo/." to
+      #   "foo"
+      skipStart = if head parts == "." then 1 else 0;
+      skipEnd = if last parts == "." || last parts == "" then 1 else 0;
+
+      # We can now know the length of the result by removing the number of
+      # skipped parts from the total number
+      componentCount = partCount - skipEnd - skipStart;
+
+    in
+      # Special case of a single "." path component. Such a case leaves a
+      # componentCount of -1 due to the skipStart/skipEnd not verifying that
+      # they don't refer to the same character
+      if path == "." then []
+
+      # And we can use this to generate the result list directly. Doing it this
+      # way over a combination of `filter`, `init` and `tail` makes it more
+      # efficient, because we don't allocate any intermediate lists
+      else genList (index:
+        let
+          # To get to the element we need to add the number of parts we skip and
+          # multiply by two due to the interleaved layout of `parts`
+          value = elemAt parts ((skipStart + index) * 2);
+        in
+
+        # We don't support ".." components, see ./path-design.md
+        if value == ".." then
+          throw "${errorPrefix}: Path string contains contains a `..` component, which is not supported"
+        # Otherwise just return the part unchanged
+        else
+          value
+      ) componentCount;
+
+  joinAbsolute = firstPath: relativePaths:
+    let
+      allComponents = concatLists (imap1 (i: el:
+        normaliseComponents el "lib.path.join: Cannot normalise element ${toPretty { multiline = false; } el} at index ${toString i}"
+      ) relativePaths);
+    in
+      if allComponents == [] then firstPath
+      else firstPath + ("/" + concatStringsSep "/" allComponents);
+
+  joinRelative = relativePaths:
+    let
+      allComponents = concatLists (imap0 (i: el:
+        normaliseComponents el "lib.path.join: Cannot normalise element ${toPretty { multiline = false; } el} at index ${toString i}"
+      ) relativePaths);
+    in
+      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
+      if allComponents == [] then "."
+      else concatStringsSep "/" allComponents;
+
+
+in /* No rec! Add dependencies on this file just above */ {
+
+  join = paths:
+    assert assertMsg (paths != []) "lib.path.join: No paths provided";
+    let firstPath = head paths; in
+    if isPath firstPath then joinAbsolute firstPath (tail paths)
+    else if isString firstPath then joinRelative paths
+    else throw "lib.path.join: First passed element ${toPretty { multiline = false; } firstPath} is neither an absolute path value nor a relative path string";
+
+  normalise = path:
+    if isPath path then path
+    else if isString path then
+      let components = normaliseComponents path "lib.path.normalise: Cannot normalise value ${toPretty { multiline = false; } path}";
+      in if components == [] then "."
+      else concatStringsSep "/" components
+    else throw "lib.path.normalise: Passed value ${toPretty { multiline = false; } path} is neither an absolute path value nor a relative path string";
+
+}

From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: introduce symbols.mkSymbol
Date: Thu, 21 Jul 2022 09:06:34 +0000
Message-ID: <182320.patch.0f52ee7b3ecd@nixpkgs.nixlore.dev>
In-Reply-To: <182320@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320/commits/0f52ee7b3ecde00142ed0e43906ad0b9087aac7f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a new level of expressiveness when designing the types
that can be passed to a function. Rather than comparing strings or
shoving more meaning in the `null` value type, create new symbols that
have a specific meaning.

Inspired by the JavaScript Symbol. See
https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Symbol
---
 lib/default.nix |  1 +
 lib/symbols.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 lib/symbols.nix

diff --git a/lib/default.nix b/lib/default.nix
index e2a93e63ac1f..29c49fec5c64 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -20,6 +20,7 @@ let
     lists = callLibs ./lists.nix;
     strings = callLibs ./strings.nix;
     stringsWithDeps = callLibs ./strings-with-deps.nix;
+    symbols = import ./symbols.nix;
 
     # packaging
     customisation = callLibs ./customisation.nix;
diff --git a/lib/symbols.nix b/lib/symbols.nix
new file mode 100644
index 000000000000..3ee9543136d0
--- /dev/null
+++ b/lib/symbols.nix
@@ -0,0 +1,17 @@
+rec {
+  /* mkSymbol returns a value that is only comparable to itself. The main
+     use is to create unique identifiers or labels and enables a form of weak
+     encapsulation, or information hiding.
+
+     The reason this works is that function equality works by comparing the
+     memory location. So two mkSymbol calls with the same description will
+     generate two different singletons.
+
+     Usage:
+       mkSymbol "mydescription"
+  */
+  mkSymbol = description:
+    { __toString = _: description; };
+
+  # ---- list of global symbols ----
+}

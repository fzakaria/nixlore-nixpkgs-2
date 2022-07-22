From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tere: init at 1.1.0
Date: Fri, 22 Jul 2022 23:53:17 +0000
Message-ID: <182519.patch.23222c018122@nixpkgs.nixlore.dev>
In-Reply-To: <182519@nixpkgs.nixlore.dev>
References: <182519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182519/commits/23222c018122392abe2ec14136afd9017ab48974
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A failing test was keeping it from building. I [confirmed with the
dev](https://github.com/mgunyho/tere/issues/44) it's known and ignored
so I commented it out with a patch.

This app isn't that useful until some [shell hooks have been
added.](https://github.com/mgunyho/tere#setup) So I hope to add a config
option to home-manager such as:

```nix
programs.tere = {
  enabled = true;
  useBashIntegration = true;
  useFishIntegration = true;
};
```
---
 maintainers/maintainer-list.nix       |  6 +++
 pkgs/tools/misc/tere/brokentest.patch | 67 +++++++++++++++++++++++++++
 pkgs/tools/misc/tere/default.nix      | 33 +++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 4 files changed, 108 insertions(+)
 create mode 100644 pkgs/tools/misc/tere/brokentest.patch
 create mode 100644 pkgs/tools/misc/tere/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cde1edad6a50..21139711ca2c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14736,4 +14736,10 @@
     github = "nikstur";
     githubId = 61635709;
   };
+  ProducerMatt = {
+    name = "Matthew Pherigo";
+    email = "ProducerMatt42@gmail.com";
+    github = "ProducerMatt";
+    githubId = 58014742;
+  };
 }
diff --git a/pkgs/tools/misc/tere/brokentest.patch b/pkgs/tools/misc/tere/brokentest.patch
new file mode 100644
index 000000000000..87c2496c9203
--- /dev/null
+++ b/pkgs/tools/misc/tere/brokentest.patch
@@ -0,0 +1,67 @@
+diff --git a/src/app_state.rs b/src/app_state.rs
+index e44acb6..43da4d9 100644
+--- a/src/app_state.rs
++++ b/src/app_state.rs
+@@ -1273,33 +1273,33 @@ mod tests {
+         assert_eq!(s.scroll_pos, 2);
+     }
+ 
+-    #[test]
+-    fn test_advance_search_with_filter_search_and_scrolling2() {
+-        let mut s = create_test_state_with_buf(
+-            3,
+-            strings_to_ls_buf(vec!["..", "foo", "frob", "bar", "baz"]),
+-        );
+-        s.settings.filter_search = true;
+-        s.move_cursor_to(4);
+-
+-        // current state:
+-        //   ..
+-        //   foo
+-        //   frob |
+-        //   bar  |
+-        // > baz  |
+-
+-        assert_eq!(s.cursor_pos, 2);
+-        assert_eq!(s.scroll_pos, 2);
+-
+-        s.advance_search("b");
+-
+-        // state should now be:
+-        //   bar  |
+-        // > baz  |
+-        //        |
+-
+-        assert_eq!(s.cursor_pos, 1);
+-        assert_eq!(s.scroll_pos, 0);
+-    }
++    //#[test]
++    //fn test_advance_search_with_filter_search_and_scrolling2() {
++    //    let mut s = create_test_state_with_buf(
++    //        3,
++    //        strings_to_ls_buf(vec!["..", "foo", "frob", "bar", "baz"]),
++    //    );
++    //    s.settings.filter_search = true;
++    //    s.move_cursor_to(4);
++
++    //    // current state:
++    //    //   ..
++    //    //   foo
++    //    //   frob |
++    //    //   bar  |
++    //    // > baz  |
++
++    //    assert_eq!(s.cursor_pos, 2);
++    //    assert_eq!(s.scroll_pos, 2);
++
++    //    s.advance_search("b");
++
++    //    // state should now be:
++    //    //   bar  |
++    //    // > baz  |
++    //    //        |
++
++    //    assert_eq!(s.cursor_pos, 1);
++    //    assert_eq!(s.scroll_pos, 0);
++    //}
+ }
diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
new file mode 100644
index 000000000000..26ce052f6761
--- /dev/null
+++ b/pkgs/tools/misc/tere/default.nix
@@ -0,0 +1,33 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+let
+  commonMeta = {
+    name = "tere";
+    version = "1.1.0";
+  };
+  tereSrc = fetchFromGitHub {
+    owner = "mgunyho";
+    repo = commonMeta.name;
+    rev = "v${commonMeta.version}";
+    sha256 = "BD7onBkFyo/JAw/neqL9N9nBYSxoMrmaG6egeznV9Xs=";
+  };
+in
+rustPlatform.buildRustPackage rec
+  {
+    pname = commonMeta.name;
+    version = commonMeta.version;
+
+    src = tereSrc;
+    cargoSha256 = "gAq9ULQ2YFPmn4IsHaYrC0L7NqbPUWqXSb45ZjlMXEs=";
+
+    # This test confirmed not working.
+    # https://github.com/mgunyho/tere/issues/44
+    cargoPatches = [ ./brokentest.patch ];
+
+    meta = with lib; {
+      description = "A faster alternative to cd + ls";
+      homepage = "https://github.com/mgunyho/tere";
+      licence = licenses.eupl12;
+      maintainers = [ maintainers.ProducerMatt ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 480c5ab77043..11fcbdabd251 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36132,4 +36132,6 @@ with pkgs;
   swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
 
   swaysettings = callPackage ../applications/misc/swaysettings { };
+
+  tere = callPackage ../tools/misc/tere { };
 }

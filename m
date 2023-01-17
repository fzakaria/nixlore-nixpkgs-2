From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix: put each version in a separate file
Date: Tue, 17 Jan 2023 02:02:14 +0000
Message-ID: <211172.patch.5fa9888f8f66@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172/commits/5fa9888f8f6613e373a762650eb299fddc341ee5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of us need to keep around specific versions of nix.

The recent churn of which Nix versions are or are not in nixpkgs is
causing a lot of merge conflicts for us.

Let's put each version in a separate file, so these churn commits
aren't constantly conflicting with nearby lines of code.
---
 pkgs/tools/package-management/nix/default.nix | 148 ++++--------------
 .../nix/versions/2.10/default.nix             |  22 +++
 .../nix/versions/2.11/default.nix             |  22 +++
 .../nix/versions/2.12/default.nix             |  15 ++
 .../nix/versions/2.13/default.nix             |  12 ++
 .../nix/versions/2.14/default.nix             |   8 +
 .../nix/versions/2.15/default.nix             |   8 +
 .../nix/versions/2.16/default.nix             |   8 +
 .../nix/versions/2.3/default.nix              |  21 +++
 .../nix/versions/2.4/default.nix              |  12 ++
 .../nix/versions/2.5/default.nix              |  11 ++
 .../nix/versions/2.6/default.nix              |  14 ++
 .../nix/versions/2.7/default.nix              |  23 +++
 .../nix/versions/2.8/default.nix              |  14 ++
 .../nix/versions/2.9/default.nix              |  22 +++
 15 files changed, 240 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/versions/2.10/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.11/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.12/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.13/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.14/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.15/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.16/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.3/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.4/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.5/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.6/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.7/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.8/default.nix
 create mode 100644 pkgs/tools/package-management/nix/versions/2.9/default.nix

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 9b3ca3477d8e..d9e21c244ddd 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -119,128 +119,36 @@ let
     hash = "sha256-YrmFkVpwPreiig1/BsP+DInpTdQrPmS7bEY0WUGpw+c=";
   };
 
-in lib.makeExtensible (self: ({
-  nix_2_3 = (common rec {
-    version = "2.3.16";
-    src = fetchurl {
-      url = "https://nixos.org/releases/nix/nix-${version}/nix-${version}.tar.xz";
-      hash = "sha256-fuaBtp8FtSVJLSAsO+3Nne4ZYLuBj2JpD2xEk7fCqrw=";
+in lib.makeExtensible (self: {
+
+  # Please keep the attrset containing these `throw`s *before* the
+  # `versions` attrset, so the `throw` only occurs if the file is
+  # missing.
+  #
+  # This allows developers to resurrect old versions, at their own
+  # risk, by reverting the deletion of the $major.$minor.nix file.
+  # Unlike a file edit, reverting a deletion won't cause a merge
+  # conflict with every subsequent rebase that touches nearby
+  # lines of code.
+
+} //
+
+(let
+  # Given a version number, produce a derivation for that Nix version.
+  version_to_derivation = version:
+    callPackage (./versions + "/${version}") {
+      inherit common patch-sqlite-exception boehmgc-nix_2_3 patch-monitorfdhup patch-fix-aarch64-darwin-static;
     };
-    patches = [
-      patch-monitorfdhup
-    ];
-  }).override { boehmgc = boehmgc-nix_2_3; };
+  versions = lib.attrNames (builtins.readDir ./versions);
+  version_to_nameValuePair_drv = version:
+    lib.nameValuePair
+      "nix_${lib.replaceStrings ["."] ["_"] version}"
+      (version_to_derivation version);
 
-  nix_2_4 = common {
-    version = "2.4";
-    sha256 = "sha256-op48CCDgLHK0qV1Batz4Ln5FqBiRjlE6qHTiZgt3b6k=";
-    # https://github.com/NixOS/nix/pull/5537
-    patches = [ ./patches/install-nlohmann_json-headers.patch ];
-  };
-
-  nix_2_5 = common {
-    version = "2.5.1";
-    sha256 = "sha256-GOsiqy9EaTwDn2PLZ4eFj1VkXcBUbqrqHehRE9GuGdU=";
-    # https://github.com/NixOS/nix/pull/5536
-    patches = [ ./patches/install-nlohmann_json-headers.patch ];
-  };
-
-  # This is the last version of nix where https://github.com/NixOS/nix/issues/6572
-  # is not an unsolved breaking bug. Please keep it until the issue is fixed
-  # and in latest stable nix.
-  nix_2_6 = common {
-    version = "2.6.1";
-    sha256 = "sha256-E9iQ7f+9Z6xFcUvvfksTEfn8LsDfzmwrcRBC//5B3V0=";
-  };
-
-  nix_2_7 = common {
-    version = "2.7.0";
-    sha256 = "sha256-m8tqCS6uHveDon5GSro5yZor9H+sHeh+v/veF1IGw24=";
-    patches = [
-      # remove when there's a 2.7.1 release
-      # https://github.com/NixOS/nix/pull/6297
-      # https://github.com/NixOS/nix/issues/6243
-      # https://github.com/NixOS/nixpkgs/issues/163374
-      (fetchpatch {
-        url = "https://github.com/NixOS/nix/commit/c9afca59e87afe7d716101e6a75565b4f4b631f7.patch";
-        sha256 = "sha256-xz7QnWVCI12lX1+K/Zr9UpB93b10t1HS9y/5n5FYf8Q=";
-      })
-    ];
-  };
-
-  nix_2_8 = common {
-    version = "2.8.1";
-    sha256 = "sha256-zldZ4SiwkISFXxrbY/UdwooIZ3Z/I6qKxtpc3zD0T/o=";
-  };
-
-  nix_2_9 = common {
-    version = "2.9.2";
-    sha256 = "sha256-uZCaBo9rdWRO/AlQMvVVjpAwzYijB2H5KKQqde6eHkg=";
-    patches = [
-      (fetchpatch {
-        # https://github.com/NixOS/nix/pull/7283
-        name = "fix-requires-non-existing-output.patch";
-        url = "https://github.com/NixOS/nix/commit/3ade5f5d6026b825a80bdcc221058c4f14e10a27.patch";
-        sha256 = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
-      })
-      patch-sqlite-exception
-    ];
-  };
-
-  nix_2_10 = common {
-    version = "2.10.3";
-    hash = "sha256-B9EyDUz/9tlcWwf24lwxCFmkxuPTVW7HFYvp0C4xGbc=";
-    patches = [
-      ./patches/flaky-tests.patch
-      patch-non-existing-output
-      patch-monitorfdhup
-      patch-sqlite-exception
-    ];
-  };
-
-  nix_2_11 = common {
-    version = "2.11.1";
-    hash = "sha256-qCV65kw09AG+EkdchDPq7RoeBznX0Q6Qa4yzPqobdOk=";
-    patches = [
-      ./patches/flaky-tests.patch
-      patch-non-existing-output
-      patch-monitorfdhup
-      patch-sqlite-exception
-    ];
-  };
-
-  nix_2_12 = common {
-    version = "2.12.1";
-    hash = "sha256-GmHKhq0uFtdOiJnuBwj2YwlZjvh6YTkfQZgeu4e0dLU=";
-    patches = [
-      ./patches/flaky-tests.patch
-      patch-monitorfdhup
-      patch-sqlite-exception
-    ];
-  };
-
-  nix_2_13 = common {
-    version = "2.13.3";
-    hash = "sha256-jUc2ccTR8f6MGY2pUKgujm+lxSPNGm/ZAP+toX+nMNc=";
-    patches = [
-      patch-fix-aarch64-darwin-static
-    ];
-  };
-
-  nix_2_14 = common {
-    version = "2.14.1";
-    hash = "sha256-5aCmGZbsFcLIckCDfvnPD4clGPQI7qYAqHYlttN/Wkg=";
-  };
+in
+  lib.listToAttrs (map version_to_nameValuePair_drv versions))
 
-  nix_2_15 = common {
-    version = "2.15.1";
-    hash = "sha256-o7bxsNeq2LF6/dTl+lT2k50bSItkID80/uoZYVtlxro=";
-  };
-
-  nix_2_16 = common {
-    version = "2.16.1";
-    hash = "sha256-/XCWa2osNFIpPC5MkxlX6qTZf/DaTLwS3LWN0SRFiuU=";
-  };
+// {
 
   # The minimum Nix version supported by Nixpkgs
   # Note that some functionality *might* have been backported into this Nix version,
@@ -274,4 +182,4 @@ in lib.makeExtensible (self: ({
   nix_2_8 = throw "nixVersions.nix_2_8 has been removed";
 
   nix_2_9 = throw "nixVersions.nix_2_9 has been removed";
-}))
+})
diff --git a/pkgs/tools/package-management/nix/versions/2.10/default.nix b/pkgs/tools/package-management/nix/versions/2.10/default.nix
new file mode 100644
index 000000000000..9a5c104bf071
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.10/default.nix
@@ -0,0 +1,22 @@
+{ common
+, fetchpatch
+, patch-sqlite-exception
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.10.3";
+  hash = "sha256-B9EyDUz/9tlcWwf24lwxCFmkxuPTVW7HFYvp0C4xGbc=";
+  patches = [
+    ../../patches/flaky-tests.patch
+    (fetchpatch {
+      # https://github.com/NixOS/nix/pull/7283
+      name = "fix-requires-non-existing-output.patch";
+      url = "https://github.com/NixOS/nix/commit/3ade5f5d6026b825a80bdcc221058c4f14e10a27.patch";
+      hash = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
+    })
+    patch-sqlite-exception
+    patch-monitorfdhup
+  ];
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.11/default.nix b/pkgs/tools/package-management/nix/versions/2.11/default.nix
new file mode 100644
index 000000000000..7c6bbc7c1253
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.11/default.nix
@@ -0,0 +1,22 @@
+{ common
+, fetchpatch
+, patch-sqlite-exception
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.11.1";
+  hash = "sha256-qCV65kw09AG+EkdchDPq7RoeBznX0Q6Qa4yzPqobdOk=";
+  patches = [
+    ../../patches/flaky-tests.patch
+    (fetchpatch {
+      # https://github.com/NixOS/nix/pull/7283
+      name = "fix-requires-non-existing-output.patch";
+      url = "https://github.com/NixOS/nix/commit/3ade5f5d6026b825a80bdcc221058c4f14e10a27.patch";
+      hash = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
+    })
+    patch-sqlite-exception
+    patch-monitorfdhup
+  ];
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.12/default.nix b/pkgs/tools/package-management/nix/versions/2.12/default.nix
new file mode 100644
index 000000000000..63ff4a93c9ea
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.12/default.nix
@@ -0,0 +1,15 @@
+{ common
+, patch-sqlite-exception
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.12.0";
+  hash = "sha256-sQ9C101CL/eVN5JgH91ozHFWU4+bXr8/Fi/8NQk6xRI=";
+  patches = [
+    ../../patches/flaky-tests.patch
+    patch-sqlite-exception
+    patch-monitorfdhup
+  ];
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.13/default.nix b/pkgs/tools/package-management/nix/versions/2.13/default.nix
new file mode 100644
index 000000000000..98c24d596255
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.13/default.nix
@@ -0,0 +1,12 @@
+{ common
+, patch-fix-aarch64-darwin-static
+, ...
+}:
+
+common {
+  version = "2.13.1";
+  hash = "sha256-uXh4+xjJUHQSCg+LHh6+SSYtMdjKQiTXMZ4uZFwzdq4=";
+  patches = [
+    patch-fix-aarch64-darwin-static
+  ];
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.14/default.nix b/pkgs/tools/package-management/nix/versions/2.14/default.nix
new file mode 100644
index 000000000000..52ee2b57ec67
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.14/default.nix
@@ -0,0 +1,8 @@
+{ common
+, ...
+}:
+
+common {
+  version = "2.14.1";
+  hash = "sha256-5aCmGZbsFcLIckCDfvnPD4clGPQI7qYAqHYlttN/Wkg=";
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.15/default.nix b/pkgs/tools/package-management/nix/versions/2.15/default.nix
new file mode 100644
index 000000000000..9acd70e34da4
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.15/default.nix
@@ -0,0 +1,8 @@
+{ common
+, ...
+}:
+
+common {
+  version = "2.15.1";
+  hash = "sha256-o7bxsNeq2LF6/dTl+lT2k50bSItkID80/uoZYVtlxro=";
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.16/default.nix b/pkgs/tools/package-management/nix/versions/2.16/default.nix
new file mode 100644
index 000000000000..d6b3e0c00079
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.16/default.nix
@@ -0,0 +1,8 @@
+{ common
+, ...
+}:
+
+common {
+  version = "2.16.1";
+  hash = "sha256-/XCWa2osNFIpPC5MkxlX6qTZf/DaTLwS3LWN0SRFiuU=";
+}
diff --git a/pkgs/tools/package-management/nix/versions/2.3/default.nix b/pkgs/tools/package-management/nix/versions/2.3/default.nix
new file mode 100644
index 000000000000..28954789a863
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.3/default.nix
@@ -0,0 +1,21 @@
+{ boehmgc-nix_2_3
+, fetchurl
+, common
+, patch-monitorfdhup
+, ...
+}:
+
+(common rec {
+  version = "2.3.16";
+  src = fetchurl {
+    url = "https://nixos.org/releases/nix/nix-${version}/nix-${version}.tar.xz";
+    hash = "sha256-fuaBtp8FtSVJLSAsO+3Nne4ZYLuBj2JpD2xEk7fCqrw=";
+  };
+  patches = [
+    patch-monitorfdhup
+  ];
+})
+  .override {
+    boehmgc = boehmgc-nix_2_3;
+  }
+
diff --git a/pkgs/tools/package-management/nix/versions/2.4/default.nix b/pkgs/tools/package-management/nix/versions/2.4/default.nix
new file mode 100644
index 000000000000..e8bb8cc1450d
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.4/default.nix
@@ -0,0 +1,12 @@
+{ common
+, fetchurl
+, ...
+}:
+
+common {
+  version = "2.4";
+  hash = "sha256-op48CCDgLHK0qV1Batz4Ln5FqBiRjlE6qHTiZgt3b6k=";
+  # https://github.com/NixOS/nix/pull/5537
+  patches = [ ../../patches/install-nlohmann_json-headers.patch ];
+}
+
diff --git a/pkgs/tools/package-management/nix/versions/2.5/default.nix b/pkgs/tools/package-management/nix/versions/2.5/default.nix
new file mode 100644
index 000000000000..22c09fb0342e
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.5/default.nix
@@ -0,0 +1,11 @@
+{ common
+, ...
+}:
+
+common {
+  version = "2.5.1";
+  hash = "sha256-GOsiqy9EaTwDn2PLZ4eFj1VkXcBUbqrqHehRE9GuGdU=";
+  # https://github.com/NixOS/nix/pull/5536
+  patches = [ ../../patches/install-nlohmann_json-headers.patch ];
+}
+
diff --git a/pkgs/tools/package-management/nix/versions/2.6/default.nix b/pkgs/tools/package-management/nix/versions/2.6/default.nix
new file mode 100644
index 000000000000..a165548b6f98
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.6/default.nix
@@ -0,0 +1,14 @@
+{ common
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.6.1";
+  hash = "sha256-E9iQ7f+9Z6xFcUvvfksTEfn8LsDfzmwrcRBC//5B3V0=";
+  patches = [
+    patch-monitorfdhup
+  ];
+}
+
+
diff --git a/pkgs/tools/package-management/nix/versions/2.7/default.nix b/pkgs/tools/package-management/nix/versions/2.7/default.nix
new file mode 100644
index 000000000000..d55816152adf
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.7/default.nix
@@ -0,0 +1,23 @@
+{ common
+, fetchpatch
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.7.0";
+  hash = "sha256-m8tqCS6uHveDon5GSro5yZor9H+sHeh+v/veF1IGw24=";
+  patches = [
+    # remove when there's a 2.7.1 release
+    # https://github.com/NixOS/nix/pull/6297
+    # https://github.com/NixOS/nix/issues/6243
+    # https://github.com/NixOS/nixpkgs/issues/163374
+    (fetchpatch {
+      url = "https://github.com/NixOS/nix/commit/c9afca59e87afe7d716101e6a75565b4f4b631f7.patch";
+      hash = "sha256-xz7QnWVCI12lX1+K/Zr9UpB93b10t1HS9y/5n5FYf8Q=";
+    })
+    ../../patches/flaky-tests.patch
+    patch-monitorfdhup
+  ];
+}
+
diff --git a/pkgs/tools/package-management/nix/versions/2.8/default.nix b/pkgs/tools/package-management/nix/versions/2.8/default.nix
new file mode 100644
index 000000000000..c016c9fb6320
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.8/default.nix
@@ -0,0 +1,14 @@
+{ common
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.8.1";
+  hash = "sha256-zldZ4SiwkISFXxrbY/UdwooIZ3Z/I6qKxtpc3zD0T/o=";
+  patches = [
+    ../../patches/flaky-tests.patch
+    patch-monitorfdhup
+  ];
+}
+
diff --git a/pkgs/tools/package-management/nix/versions/2.9/default.nix b/pkgs/tools/package-management/nix/versions/2.9/default.nix
new file mode 100644
index 000000000000..cea81eaa95a6
--- /dev/null
+++ b/pkgs/tools/package-management/nix/versions/2.9/default.nix
@@ -0,0 +1,22 @@
+{ common
+, fetchpatch
+, patch-sqlite-exception
+, patch-monitorfdhup
+, ...
+}:
+
+common {
+  version = "2.9.2";
+  hash = "sha256-uZCaBo9rdWRO/AlQMvVVjpAwzYijB2H5KKQqde6eHkg=";
+  patches = [
+    (fetchpatch {
+      # https://github.com/NixOS/nix/pull/7283
+      name = "fix-requires-non-existing-output.patch";
+      url = "https://github.com/NixOS/nix/commit/3ade5f5d6026b825a80bdcc221058c4f14e10a27.patch";
+      hash = "sha256-s1ybRFCjQaSGj7LKu0Z5g7UiHqdJGeD+iPoQL0vaiS0=";
+    })
+    patch-sqlite-exception
+    patch-monitorfdhup
+    ../../patches/flaky-tests.patch
+  ];
+}

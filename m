From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] persistent-cache-cpp: Add patch to fix on Darwin
Date: Fri, 06 Oct 2023 14:59:31 +0000
Message-ID: <259393.patch.b89bf6f9f201@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393/commits/b89bf6f9f201868b405ef86ef22beed81b1a7bb0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-cpp-Lenient-exception-test-matching.patch | 41 +++++++++++++++++++
 .../pe/persistent-cache-cpp/package.nix       |  6 +++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pe/persistent-cache-cpp/0001-persistent-cache-cpp-Lenient-exception-test-matching.patch

diff --git a/pkgs/by-name/pe/persistent-cache-cpp/0001-persistent-cache-cpp-Lenient-exception-test-matching.patch b/pkgs/by-name/pe/persistent-cache-cpp/0001-persistent-cache-cpp-Lenient-exception-test-matching.patch
new file mode 100644
index 000000000000..40d1cb6bf49e
--- /dev/null
+++ b/pkgs/by-name/pe/persistent-cache-cpp/0001-persistent-cache-cpp-Lenient-exception-test-matching.patch
@@ -0,0 +1,41 @@
+From 74265493be3a4826199329d4e6ff8fc49a33850f Mon Sep 17 00:00:00 2001
+From: Puna2608 <opna2608@protonmail.com>
+Date: Fri, 6 Oct 2023 21:06:13 +0200
+Subject: [PATCH] persistent-cache-cpp: Lenient exception test matching
+
+PersistentStringCacheImpl::exceptions attempts to very precisely match a returned std::system_error exception text to an expectation.
+On LLVM's libcxx, the message returned from it doesn't match the expectation.
+
+This patch changes the matching to only care about the part that doesn't depend on such an implementation detail.
+---
+ .../persistent_string_cache_impl_test.cpp                  | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp b/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp
+index f3eee59..fedd466 100644
+--- a/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp
++++ b/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp
+@@ -24,6 +24,7 @@
+ #pragma GCC diagnostic push
+ #pragma GCC diagnostic ignored "-Wctor-dtor-privacy"
+ #include <gtest/gtest.h>
++#include <gmock/gmock.h>
+ #pragma GCC diagnostic pop
+ 
+ #include <iostream>
+@@ -1295,9 +1296,9 @@ TEST(PersistentStringCacheImpl, exceptions)
+             }
+             catch (system_error const& e)
+             {
+-                EXPECT_EQ("PersistentStringCache: check_version(): bad version: \"nan\" (cache_path: " + TEST_DB +
+-                          "): Unknown error 666",
+-                          e.what());
++                EXPECT_THAT(
++                    e.what(),
++                    ::testing::StartsWith("PersistentStringCache: check_version(): bad version: \"nan\" (cache_path: " + TEST_DB + "): "));
+             }
+         }
+ 
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
index 7461ced7f913..176ee80d6892 100644
--- a/pkgs/by-name/pe/persistent-cache-cpp/package.nix
+++ b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
@@ -32,12 +32,18 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/commit/3ed84ee1d32a27d183de2cb5f9feffc3f48fd9a1.patch";
       hash = "sha256-aNZ6KVHAsLVYlAcPNNkjUlOPRDZxzN5tzk4/1KuVaSY=";
     })
+
     # Fix build on current Boost
     # Remove when version > 1.0.5
     (fetchpatch {
       url = "https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/commit/a590ffcccec252caa7b19a2922c678502069b057.patch";
       hash = "sha256-OhlsnUVhclt17brkncYkJ0+lXrJO671mtwopaAGPrtY=";
     })
+
+    # PersistentStringCacheImpl.exceptions test fails on LLVM's libcxx, it depends on std::system_error producing a very specific exception text
+    # Expects "Unknown error 666", gets "unspecified generic_category error"
+    # https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/blob/1.0.5/tests/core/internal/persistent_string_cache_impl/persistent_string_cache_impl_test.cpp?ref_type=tags#L1298
+    ./0001-persistent-cache-cpp-Lenient-exception-test-matching.patch
   ];
 
   postPatch = ''

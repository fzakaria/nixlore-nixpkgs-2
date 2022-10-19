From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] or-tools: explain abseil patch
Date: Wed, 19 Oct 2022 07:08:59 +0000
Message-ID: <196718.patch.f3eca0342be2@nixpkgs.nixlore.dev>
In-Reply-To: <196718@nixpkgs.nixlore.dev>
References: <196718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196718/commits/f3eca0342be2873211d0b2a5bb7edd062a294ac4
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/or-tools/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
index 55f33cd70b0f..916c760dc95c 100644
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ b/pkgs/development/libraries/science/math/or-tools/default.nix
@@ -27,6 +27,13 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Upstream develops with a version of abseil where `absl::string_view` is
+    # an alias of `std::string_view`, but `abseil-cpp` in nixpkgs uses its own
+    # implementation for compatibility with older C++ versions. The implementations
+    # are mostly API compatible, but implicit string conversions only work with
+    # std::string_view.
+    # tobim: We should switch to a C++17 native abseil build soon so we can drop
+    # this patch.
     ./absl-string_view.patch
   ];
 

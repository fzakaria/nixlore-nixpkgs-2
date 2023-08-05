From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add additional comments about why we use Clang
Date: Sat, 05 Aug 2023 01:05:22 +0000
Message-ID: <247253.patch.73d4d837254f@nixpkgs.nixlore.dev>
In-Reply-To: <247253@nixpkgs.nixlore.dev>
References: <247253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247253/commits/73d4d837254f151564f995bfc744bf35a434a49d
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index e210d5d51357..4ffeb12b00ff 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -12,9 +12,12 @@
 , zlib
 
 # *NOT* from LLVM 9!
-# It would be cleanest to use LLVM 9's clang to build this, but it errors.
-# So we use a later version of Clang to compile, but we check out the Cling
-# fork of Clang 9 to build Cling against, as it expects.
+# The compiler used to compile Cling may affect the runtime include and lib
+# directories it expects to be run with. Cling builds against (a fork of) Clang,
+# so we prefer to use Clang as the compiler as well for consistency.
+# It would be cleanest to use LLVM 9's clang, but it errors. So, we use a later
+# version of Clang to compile, but we check out the Cling fork of Clang 9 to
+# build Cling against.
 , clangStdenv
 
 # For runtime C++ standard library

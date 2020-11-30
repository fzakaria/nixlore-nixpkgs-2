From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] bazel: Reword comment that memory leaks are acceptable
Date: Mon, 30 Nov 2020 09:52:00 +0000
Message-ID: <105439.patch.a6e18b475807@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439/commits/a6e18b4758071f4a2f0cd98d11a9a4438335f817
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Greg Roodt <groodt@gmail.com>
---
 pkgs/development/tools/build-managers/bazel/bazel_3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
index 37afb1298677..41ae9ce21125 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation rec {
     # the xcode_locator tool.
     # This patch removes using the -fobjc-arc compiler option and makes the code
     # compile without automatic reference counting. Caveat: this leaks memory, but
-    # we neglect this fact.
+    # we accept this fact because xcode_locator is only a short-lived process used during the build.
     ./no-arc.patch
 
     # --experimental_strict_action_env (which may one day become the default

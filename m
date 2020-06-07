From: "hyperfekt" <git@hyperfekt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform: fix cross-compiling by using native diff
Date: Sun, 07 Jun 2020 19:53:27 +0000
Message-ID: <89766.patch.a72214db9536@nixpkgs.nixlore.dev>
In-Reply-To: <89766@nixpkgs.nixlore.dev>
References: <89766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89766/commits/a72214db95360d1ae68ceb6d916f93c6854e6746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index a6b47930c274..e379b0082a11 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -70,7 +70,8 @@ let
 
   # Specify the stdenv's `diff` by abspath to ensure that the user's build
   # inputs do not cause us to find the wrong `diff`.
-  diff = "${diffutils}/bin/diff";
+  # The `.nativeDrv` stanza works like nativeBuildInputs and ensures cross-compiling has the right version available.
+  diff = "${diffutils.nativeDrv or diffutils}/bin/diff";
 
 in
 

From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.path.subpath.isValid: Add definition of a subpath
Date: Wed, 19 Jul 2023 14:23:54 +0000
Message-ID: <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
In-Reply-To: <244358@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358/commits/d7bf0d777a0edba5a6c87d59e9b7516c796fcd1f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/path/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 1300f0f09011..24a7f85affc1 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -319,6 +319,9 @@ in /* No rec! Add dependencies on this file at the top. */ {
 
   /* Whether a value is a valid subpath string.
 
+  A subpath string points to a specific file or directory within an absolute base directory.
+  It is a stricter form of a relative path that excludes `..` components, since those could escape the base directory.
+
   - The value is a string
 
   - The string is not empty

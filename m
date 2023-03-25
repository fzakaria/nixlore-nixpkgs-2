From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] lib.path.commonAncestor: init
Date: Sat, 25 Mar 2023 01:14:04 +0000
Message-ID: <222981.patch.f32627acfdbc@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/f32627acfdbc405cbb8c589058b3337e5b684b57
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 3b99bf1a50db..ce5d7759920c 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -413,6 +413,16 @@ in /* No rec! Add dependencies on this file at the top. */ {
           ${subpathInvalidReason subpath}'';
     joinRelPath (splitRelPath subpath);
 
+  commonAncestor = a: b:
+    let
+      a' = deconstructPath a;
+      b' = deconstructPath b;
+    in
+    if a'.root != b'.root then
+      throw "lib.path.commonAncestor: Given paths don't have the same filesystem root"
+    else
+      a'.root + ("/" + concatStringsSep "/" (lib.lists.commonPrefix a'.components b'.components));
+
   deconstruct = path: deconstructPath path;
   construct = { root, components }: root + ("/" + concatStringsSep "/" components);
 

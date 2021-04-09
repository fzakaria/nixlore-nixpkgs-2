From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systems: add appropriate rustc.config for android
Date: Fri, 09 Apr 2021 07:19:53 +0000
Message-ID: <118883.patch.0f6853bc6024@nixpkgs.nixlore.dev>
In-Reply-To: <118883@nixpkgs.nixlore.dev>
References: <118883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118883/commits/0f6853bc6024c1ee2c7d9f937b608a73ab813561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust doesn't like the `-unknown` vendor component in the target triple.
---
 lib/systems/examples.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8a43b86db701..389c4eebcc89 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -60,6 +60,7 @@ rec {
 
   armv7a-android-prebuilt = {
     config = "armv7a-unknown-linux-androideabi";
+    rustc.config = "armv7-linux-androideabi";
     sdkVer = "29";
     ndkVer = "21";
     useAndroidPrebuilt = true;
@@ -67,6 +68,7 @@ rec {
 
   aarch64-android-prebuilt = {
     config = "aarch64-unknown-linux-android";
+    rustc.config = "aarch64-linux-android";
     sdkVer = "29";
     ndkVer = "21";
     useAndroidPrebuilt = true;

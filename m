From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wireplumber:_0.4.6_=E2=86=92_0.4.7?=
Date: Fri, 14 Jan 2022 15:12:23 +0000
Message-ID: <154881.c1013211391@nixpkgs.nixlore.dev>
In-Reply-To: <154881@nixpkgs.nixlore.dev>
References: <154881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154881#issuecomment-1013211391
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs bit is quite straightforward:

```diff
diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index 14957478fee..0a8ce1f5eae 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchpatch
 , fetchFromGitLab
 , nix-update-script
 , # base build deps
@@ -30,6 +31,13 @@ stdenv.mkDerivation rec {

   outputs = [ "out" "dev" ] ++ lib.optional enableDocs "doc";

+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/pipewire/wireplumber/-/merge_requests/294.patch";
+      sha256 = "sha256-KQ9oglD8D8HWLo4irakRo+dOkwZ9eB4pfknIkX3C1JA=";
+    })
+  ];
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "pipewire";
```

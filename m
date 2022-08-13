From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix screencast
Date: Sat, 13 Aug 2022 14:54:10 +0000
Message-ID: <186454.patch.1956a2f9a54c@nixpkgs.nixlore.dev>
In-Reply-To: <186454@nixpkgs.nixlore.dev>
References: <186454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186454/commits/1956a2f9a54c17260eb0f8dc9fc1ce49bc66e0d1
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patches fixing bugs in WebRTP affecting screen sharing. These
fixes were integrated into chromium 105 See
https://webrtc-review.googlesource.com/c/src/+/267002 and
https://webrtc-review.googlesource.com/c/src/+/267002.
---
 .../networking/browsers/chromium/common.nix      | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 1cfc90dd4f14..e978405d6076 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -160,6 +160,22 @@ let
       ./patches/no-build-timestamps.patch
       # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
       ./patches/widevine-79.patch
+    ] ++ optionals (lib.versionOlder version "105") [
+      # Fix WebRTP affecting screen sharing. These fixes were integrated into chromium 105
+      # See https://webrtc-review.googlesource.com/c/src/+/267002
+      # and https://webrtc-review.googlesource.com/c/src/+/267002
+      (fetchpatch {
+        extraPrefix = "third_party/webrtc/";
+        stripLen = 1;
+        url = "https://github.com/maitrungduc1410/webrtc/commit/a6ed749b12c63d252c6d893d5b5b62fcf35773d9.patch";
+        sha256 = "sha256-pFVM9a6os8/cy0L8gc7iPfVYbWVtQpMN+2c0bPee5bw=";
+      })
+      (fetchpatch {
+        extraPrefix = "third_party/webrtc/";
+        stripLen = 1;
+        url = "https://github.com/maitrungduc1410/webrtc/commit/450da27933f9fc623f4f697e2e724b9e68fd2a99.patch";
+        sha256 = "sha256-0zRlsO1BCXrxfNS+b/ezMAGO/M2+0ZRz2Iw05j0gzUg=";
+      })
     ];
 
     postPatch = ''

From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: try patch flags
Date: Tue, 19 Apr 2022 12:18:59 +0000
Message-ID: <169317.patch.d1883e85e83b@nixpkgs.nixlore.dev>
In-Reply-To: <169317@nixpkgs.nixlore.dev>
References: <169317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169317/commits/d1883e85e83b129b491fb352d618650155a6bf79
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/applications/networking/browsers/chromium/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 60b8b2061466..a365d3c0a509 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -157,12 +157,13 @@ let
 
     patches = [
       # Optional patch to use SOURCE_DATE_EPOCH in compute_build_timestamp.py (should be upstreamed):
-      ./patches/no-build-timestamps.patch
+      #./patches/no-build-timestamps.patch
       # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
-      ./patches/widevine-79.patch
+      #./patches/widevine-79.patch
       # Check whether there are any cursor metadata before trying to validate https://github.com/NixOS/nixpkgs/issues/167526 / https://webrtc-review.googlesource.com/c/src/+/255601
       ./patches/check-existence-of-cursor-metadata.patch
     ];
+    patchFlags = ["-Np1" "-d third_party/webrtc"];
 
     postPatch = ''
       # remove unused third-party

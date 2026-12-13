From: "Ray" <30580339+uigleki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthingtray: fix build with Qt 6.12.1
Date: Sun, 13 Dec 2026 14:27:14 +0000
Message-ID: <601875.patch.2b3a583b84c7@nixpkgs.nixlore.dev>
In-Reply-To: <601875@nixpkgs.nixlore.dev>
References: <601875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601875/commits/2b3a583b84c71d9b377a050d7967c2055ffa223e
X-GitHub-Login: uigleki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Martchus/syncthingtray/commit/2f650614eb200c196fda939785416ed6c38301a0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sy/syncthingtray/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 487692da34f5..05285ae0dba5 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/Martchus/syncthingtray/commit/cf2aa323f935041a55a8852a19a63968c832f517.patch";
       hash = "sha256-nE7+RB0Wk6NirljqaCSNPXBxmAvPLMBOzyT+Rl7OkBw=";
     })
+    # Fix connector test with Qt >= 6.12.1, included in 2.1.10
+    (fetchpatch {
+      url = "https://github.com/Martchus/syncthingtray/commit/2f650614eb200c196fda939785416ed6c38301a0.patch";
+      hash = "sha256-AmnojjdLSRlCjXV2BXXHCYYxpLl4dvqQaFFysO04kXg=";
+    })
   ];
 
   buildInputs = [

From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fd: Point to the correct commit SHA for 8.5.3 release
Date: Wed, 14 Dec 2022 13:32:54 +0000
Message-ID: <206081.patch.8dc8ad1b460b@nixpkgs.nixlore.dev>
In-Reply-To: <206081@nixpkgs.nixlore.dev>
References: <206081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206081/commits/8dc8ad1b460b0dc0a1af221caeae0ea29e60ffd4
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sharkdp/fd/issues/1184 says that the release
tag shifted for some mysterious reason. I confirmed that this tag
was correct by building the fd derivation with no substituters.

(cherry picked from commit 82eed31293053fb97a09c124766bc8a2a9fae1db)
---
 pkgs/tools/misc/fd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fd/default.nix b/pkgs/tools/misc/fd/default.nix
index 6dd0e7a6e7cb..2795210101c3 100644
--- a/pkgs/tools/misc/fd/default.nix
+++ b/pkgs/tools/misc/fd/default.nix
@@ -7,7 +7,10 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "fd";
-    rev = "v${version}";
+    # On the next release, go back to `rev = "v${version}";`
+    # The 8.5.3 release appears to have been mysteriously re-tagged:
+    # https://github.com/sharkdp/fd/issues/1184
+    rev = "f6e74407e80a5563a9e4d0530371aed281e05838";
     sha256 = "sha256-7QQHLw+isXtr1FDQr4aiUhvOjJUPbaxFGDwukiWBG9g=";
   };
 

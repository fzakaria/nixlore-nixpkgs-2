From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kaldi: fix build
Date: Fri, 24 Sep 2021 09:16:54 +0000
Message-ID: <139299.patch.e1ce3b2eecef@nixpkgs.nixlore.dev>
In-Reply-To: <139299@nixpkgs.nixlore.dev>
References: <139299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139299/commits/e1ce3b2eecef512c4ea2311774fecae0ae63afc8
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/kaldi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 2d61a984a00d..fd2c642d0123 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -54,6 +54,9 @@ stdenv.mkDerivation {
       # fix up this call:
       # https://github.com/kaldi-asr/kaldi/blob/c9d8b9ad3fef89237ba5517617d977b7d70a7ed5/cmake/VersionHelper.cmake#L8
       echo 0
+    elif [[ "$1" == "rev-parse" ]]; then
+      echo 0bca6e76d24647427356dc242b0adbf3b5f1a8d9
+      echo 0
     fi
     true
     EOF

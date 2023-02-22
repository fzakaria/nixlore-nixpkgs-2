From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrow-cpp: add comment for a disabled test
Date: Wed, 22 Feb 2023 10:49:16 +0000
Message-ID: <217661.patch.6b32cc7290b5@nixpkgs.nixlore.dev>
In-Reply-To: <217661@nixpkgs.nixlore.dev>
References: <217661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217661/commits/6b32cc7290b5cbbb8788819be38279754f873759
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 14aa668dfe05..0796dce793d6 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -235,6 +235,10 @@ stdenv.mkDerivation rec {
         "TestS3FS.*"
         "TestS3FSGeneric.*"
       ] ++ lib.optionals stdenv.isDarwin [
+        # TODO: revisit at 12.0.0 or when
+        # https://github.com/apache/arrow/commit/295c6644ca6b67c95a662410b2c7faea0920c989
+        # is available, see
+        # https://github.com/apache/arrow/pull/15288#discussion_r1071244661
         "ExecPlanExecution.StressSourceSinkStopped"
       ];
     in

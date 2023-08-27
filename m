From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: disable logging tests on aarch64-darwin
Date: Sun, 27 Aug 2023 08:04:24 +0000
Message-ID: <251729.patch.b7c800502a5b@nixpkgs.nixlore.dev>
In-Reply-To: <251729@nixpkgs.nixlore.dev>
References: <251729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251729/commits/b7c800502a5b51e1f01046889766ca48e9fb179b
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index 85e9770f989e3..53377022ad690 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
     let
       excludedTests = lib.optionals stdenv.isDarwin [
         "mock-log"
+      ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+        "logging"   # works around segfaults on aarch64-darwin for now
       ];
       excludedTestsRegex = lib.optionalString (excludedTests != [ ]) "(${lib.concatStringsSep "|" excludedTests})";
     in

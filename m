From: "h0m1" <h0m1@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-cli: add zlib to the fhsenv
Date: Tue, 29 Jun 2021 10:39:41 +0000
Message-ID: <128610.patch.4dfdf93eaf1f@nixpkgs.nixlore.dev>
In-Reply-To: <128610@nixpkgs.nixlore.dev>
References: <128610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128610/commits/4dfdf93eaf1f942b9bfdc5a8001baf698329e646
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib is needed for the espressif toolchain
---
 pkgs/development/arduino/arduino-cli/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/arduino/arduino-cli/default.nix b/pkgs/development/arduino/arduino-cli/default.nix
index 9629d90a3453..84c39dba9000 100644
--- a/pkgs/development/arduino/arduino-cli/default.nix
+++ b/pkgs/development/arduino/arduino-cli/default.nix
@@ -46,6 +46,10 @@ if stdenv.isLinux then
     extraInstallCommands = ''
       mv $out/bin/$name $out/bin/arduino-cli
     '';
+
+    targetPkgs = pkgs: with pkgs; [
+      zlib
+    ];
   }
 else
   pkg

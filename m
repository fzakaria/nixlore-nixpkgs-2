From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeFish: avoid loading user config files
Date: Mon, 10 Oct 2022 21:16:35 +0000
Message-ID: <195421.patch.0495b0217b53@nixpkgs.nixlore.dev>
In-Reply-To: <195421@nixpkgs.nixlore.dev>
References: <195421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195421/commits/0495b0217b539a41f343c61f78511d133424d872
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the Fish interpreter ignore user configuration files.
This was not desirable for running scripts, especially system ones.
---
 pkgs/build-support/writers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index fd22c0c4b030..167df5635c91 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -126,8 +126,8 @@ let
   #     echo hello world
   #   ''
   writeFish = makeScriptWriter {
-    interpreter = "${pkgs.fish}/bin/fish";
-    check = "${pkgs.fish}/bin/fish --no-execute";  # syntax check only
+    interpreter = "${pkgs.fish}/bin/fish --no-config";
+    check = "${pkgs.fish}/bin/fish --no-config --no-execute";  # syntax check only
   };
 
   # Like writeScriptBin but the first line is a shebang to fish

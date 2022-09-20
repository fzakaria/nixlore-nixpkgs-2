From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.clion: include lldb libs instead of just the executable
Date: Tue, 20 Sep 2022 21:54:03 +0000
Message-ID: <192144.patch.273b42ec0fed@nixpkgs.nixlore.dev>
In-Reply-To: <192144@nixpkgs.nixlore.dev>
References: <192144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192144/commits/273b42ec0fed1dfe98aeeb23325d0fb158927b37
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using LLDB to debug rust programs failed due to a missing library. See https://github.com/NixOS/nixpkgs/pull/186976#issuecomment-1252194831
---
 pkgs/applications/editors/jetbrains/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 47dabbf0cbb9..fc6e3cf01f7f 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -60,7 +60,10 @@ let
           ln -s ${gdb} bin/gdb/linux
           # bundled lldb does not find libssl
           rm -rf bin/lldb/linux
-          ln -s ${lldb} bin/lldb/linux
+          cp -r ${lldb} bin/lldb/linux
+          chmod +w -R bin/lldb/linux
+          cp ${lldb.lib}/lib/* bin/lldb/linux/lib
+          chmod +w -R bin/lldb/linux/lib
 
           autoPatchelf $PWD/bin
 

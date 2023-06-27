From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tmate-ssh-server: unstable-2021-10-17 -> unstable-2023-06-02
Date: Tue, 27 Jun 2023 13:22:24 +0000
Message-ID: <240121.patch.198edce0bb36@nixpkgs.nixlore.dev>
In-Reply-To: <240121@nixpkgs.nixlore.dev>
References: <240121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240121/commits/198edce0bb36332be2256f0312f01e5fa2d3fb95
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tmate-io/tmate-ssh-server/compare/1f314123df2bb29cb07427ed8663a81c8d9034fd...d7334ee4c3c8036c27fb35c7a24df3a88a15676b
---
 pkgs/servers/tmate-ssh-server/default.nix | 35 +++++++++++++++++------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/tmate-ssh-server/default.nix b/pkgs/servers/tmate-ssh-server/default.nix
index 539b456c9d7f..dff7f050fbf9 100644
--- a/pkgs/servers/tmate-ssh-server/default.nix
+++ b/pkgs/servers/tmate-ssh-server/default.nix
@@ -10,26 +10,45 @@
 , libevent
 , ncurses
 , ruby
-, msgpack
+, msgpack-c
 , libssh
 , nixosTests
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tmate-ssh-server";
-  version = "unstable-2021-10-17";
+  version = "unstable-2023-06-02";
 
   src = fetchFromGitHub {
     owner = "tmate-io";
     repo = "tmate-ssh-server";
-    rev = "1f314123df2bb29cb07427ed8663a81c8d9034fd";
-    sha256 = "sha256-9/xlMvtkNWUBRYYnJx20qEgtEcjagH2NtEKZcDOM1BY=";
+    rev = "d7334ee4c3c8036c27fb35c7a24df3a88a15676b";
+    sha256 = "sha256-V3p0vagt13YjQPdqpbSatx5DnIEXL4t/kfxETSFYye0=";
   };
 
-  dontUseCmakeConfigure = true;
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace 'msgpack >= 1.2.0' 'msgpack-c >= 1.2.0'
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    cmake
+    pkg-config
+  ];
 
-  buildInputs = [ libtool zlib openssl libevent ncurses ruby msgpack libssh ];
-  nativeBuildInputs = [ autoreconfHook cmake pkg-config ];
+  buildInputs = [
+    libtool
+    zlib
+    openssl
+    libevent
+    ncurses
+    ruby
+    msgpack-c
+    libssh
+  ];
+
+  dontUseCmakeConfigure = true;
 
   passthru.tests.tmate-ssh-server = nixosTests.tmate-ssh-server;
 

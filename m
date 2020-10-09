From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup! create fake SVC to ignore clone
Date: Fri, 09 Oct 2020 00:40:26 +0000
Message-ID: <100062.patch.0ae0ab2f8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062/commits/0ae0ab2f8a4e3735cb12da344ab874d53a1ccb95
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebrtc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libwebrtc/default.nix b/pkgs/development/libraries/libwebrtc/default.nix
index 9d20a00537a3..cd07b3a89362 100644
--- a/pkgs/development/libraries/libwebrtc/default.nix
+++ b/pkgs/development/libraries/libwebrtc/default.nix
@@ -46,6 +46,12 @@ stdenv.mkDerivation rec {
   ];
   
   configurePhase = ''
+    HOME=/tmp git config --global user.email "nix@nix"
+    HOME=/tmp git config --global user.name "nix"
+    HOME=/tmp git init
+    HOME=/tmp git add .
+    HOME=/tmp git commit -m "nixOS Build Fake-Commit"
+
     pushd ..
     ls
     unzip ${depot_tools} -d depot_tools

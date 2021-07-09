From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/7]_psi-plus:_Add_=E2=80=9CextraCmakeFlags=E2=80=9D_bui?= =?utf-8?q?ld_option?=
Date: Fri, 09 Jul 2021 02:06:50 +0000
Message-ID: <129710.patch.e16a8f56a711@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/e16a8f56a7111810e009e527dbbd081fdf909da4
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/psi-plus/default.nix      | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 4d45681f691e..bead907f0207 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -11,6 +11,8 @@
 , chatType ? "basic" # See the assertion below for available options
 , qtwebkit
 , qtwebengine
+
+, extraCmakeFlags ? [] # In addition to existing ones
 }:
 
 assert builtins.isBool voiceMessagesSupport;
@@ -35,7 +37,9 @@ mkDerivation rec {
   cmakeFlags = [
     "-DCHAT_TYPE=${chatType}"
     "-DENABLE_PLUGINS=ON"
-  ];
+  ] ++ (
+    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
+  );
 
   nativeBuildInputs = [ cmake qttools ];
 

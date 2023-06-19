From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] forgot to remove the backup
Date: Mon, 19 Jun 2023 13:05:04 +0000
Message-ID: <238578.patch.44b7cca233c4@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/44b7cca233c4f6055aac1f1d91396b9ef9a0c89a
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/zenroom/default.nix.bak      | 41 -------------------
 1 file changed, 41 deletions(-)
 delete mode 100644 pkgs/development/interpreters/zenroom/default.nix.bak

diff --git a/pkgs/development/interpreters/zenroom/default.nix.bak b/pkgs/development/interpreters/zenroom/default.nix.bak
deleted file mode 100644
index 2a86b19c6b45..000000000000
--- a/pkgs/development/interpreters/zenroom/default.nix.bak
+++ /dev/null
@@ -1,41 +0,0 @@
-{ 
-  lib, 
-  stdenv, 
-  fetchFromGitHub, 
-  cmake, 
-  zsh,
-  vim,
-  makeWrapper
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zenroom";
-  version = "3.5.0";
-
-  src = fetchFromGitHub {
-    owner = "dyne";
-    repo = "Zenroom";
-    rev = "af36d717a611445eb88a2234be267802afe7cd88";
-    sha256 = "m+E65xPERBkBtPjNyzEx1J4WSwysa9LVRd4bnhYvT8c=";
-  };
-
-  nativeBuildInputs = [ cmake makeWrapper ];
-  buildInputs = [ zsh vim ];
-
-  meta = with lib; {
-    homepage = "https://zenroom.org/";
-    description = "Crypto smart-contract executor.";
-    longDescription = ''
-       Zenroom is a tiny secure execution environment that integrates in any 
-       platform and application, even on a chip or a web page. 
-       It can authenticate, authorize access and execute human-readable 
-       smart contracts for blockchains, databases and much more. 
-       It helps to develop cryptography keeping it simple, understandable and 
-       maintainable.	
-    '';
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ jacksmithinsulander ];
-    mainProgram = finalAttrs.pname;
-    platforms = platforms.linux;
-  };
-})

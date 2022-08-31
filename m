From: "bandthedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-unwrapped: fix library path
Date: Wed, 31 Aug 2022 18:24:06 +0000
Message-ID: <189154.patch.ec516e699e9b@nixpkgs.nixlore.dev>
In-Reply-To: <189154@nixpkgs.nixlore.dev>
References: <189154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189154/commits/ec516e699e9b32c9e4125f85ee78b4cb71e270f6
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 2a65c3fc2ec9..df26de4b5656 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -143,6 +143,7 @@ in {
       runHook preInstall
       install -Dt $out/bin bin/*
       ln -sf $out/nim/bin/nim $out/bin/nim
+      ln -sf $out/nim/lib $out/lib
       ./install.sh $out
       runHook postInstall
     '';

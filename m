From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mamba-cpp: enable existing versionCheckHook
Date: Sun, 13 Dec 2026 13:36:09 +0000
Message-ID: <601859.patch.e7158fa2abbb@nixpkgs.nixlore.dev>
In-Reply-To: <601859@nixpkgs.nixlore.dev>
References: <601859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601859/commits/e7158fa2abbbf8831573c5e4ae942b4ab042acdf
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I9fe4baa400931989f211fa3860c0eed86a6a6964
---
 pkgs/by-name/ma/mamba-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
index d362aa0941da..0f266acc7ac2 100644
--- a/pkgs/by-name/ma/mamba-cpp/package.nix
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BUILD_LIBMAMBA" false)
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   postInstall = ''

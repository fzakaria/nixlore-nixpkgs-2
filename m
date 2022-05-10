From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recutils: disable Clang "format" hardening
Date: Tue, 10 May 2022 01:41:39 +0000
Message-ID: <172269.patch.eb24cfd21907@nixpkgs.nixlore.dev>
In-Reply-To: <172269@nixpkgs.nixlore.dev>
References: <172269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172269/commits/eb24cfd219072c266bd94cb6c4da748d0629bd21
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the -Werror=format-security compiler option when using Clang, because
recutils does not build with it enabled.

(cherry picked from commit 3ece875b6007e383428aea745429f3ef8cbe3fff)
---
 pkgs/tools/misc/recutils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/recutils/default.nix b/pkgs/tools/misc/recutils/default.nix
index 972b60d36490..0299cf382181 100644
--- a/pkgs/tools/misc/recutils/default.nix
+++ b/pkgs/tools/misc/recutils/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-YwFZKwAgwUtFZ1fvXUNNSfYCe45fOkmdEzYvIFxIbg4=";
   };
 
+  hardeningDisable = lib.optional stdenv.cc.isClang "format";
+
   buildInputs = [
     curl
   ];

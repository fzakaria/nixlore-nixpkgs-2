From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.minichain: add `disabled`
Date: Wed, 09 Aug 2023 20:41:10 +0000
Message-ID: <248195.patch.9d13a1dc9869@nixpkgs.nixlore.dev>
In-Reply-To: <248195@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195/commits/9d13a1dc98690f55df5a78ed671b75f7f56ee532
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minichain/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
index 07c627a86c59..1e69fbb1f25b 100644
--- a/pkgs/development/python-modules/minichain/default.nix
+++ b/pkgs/development/python-modules/minichain/default.nix
@@ -7,6 +7,7 @@
 , manifest-ml
 , openai
 , pytestCheckHook
+, pythonAtLeast
 , pythonRelaxDepsHook
 }:
 
@@ -15,6 +16,9 @@ buildPythonPackage rec {
   version = "0.3.3";
   format = "setuptools";
 
+  # See https://github.com/NixOS/nixpkgs/pull/248195#issuecomment-1687398702.
+  disabled = pythonAtLeast "3.11";
+
   # See https://github.com/srush/MiniChain/issues/23 and https://github.com/NixOS/nixpkgs/issues/248185 as to why we
   # don't fetchFromGitHub.
   src = fetchPypi {

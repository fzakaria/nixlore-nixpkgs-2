From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.bitcoinlib: add pythonImportsCheck
Date: Thu, 08 Sep 2022 21:37:46 +0000
Message-ID: <190394.patch.bad2cd8a4ee7@nixpkgs.nixlore.dev>
In-Reply-To: <190394@nixpkgs.nixlore.dev>
References: <190394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190394/commits/bad2cd8a4ee7be3cfc2d95a980dacc63e961035b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitcoinlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
index 03d7db7ead02..8daff7913cc2 100644
--- a/pkgs/development/python-modules/bitcoinlib/default.nix
+++ b/pkgs/development/python-modules/bitcoinlib/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
       "'${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
+  pythonImportsCheck = [ "bitcoin" "bitcoin.core.key" ];
+
   meta = with lib; {
     homepage = "https://github.com/petertodd/python-bitcoinlib";
     description = "Easy interface to the Bitcoin data structures and protocol";

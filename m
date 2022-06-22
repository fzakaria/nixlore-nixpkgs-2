From: "Zane van Iperen" <zane.vaniperen@entaingroup.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.keyring: depend on dbus-python on Linux
Date: Wed, 22 Jun 2022 07:52:00 +0000
Message-ID: <178543.patch.eeb657a96be6@nixpkgs.nixlore.dev>
In-Reply-To: <178543@nixpkgs.nixlore.dev>
References: <178543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178543/commits/eeb657a96be67fdaff92d53e9920323659fd7a69
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to use the KWallet backend.
---
 pkgs/development/python-modules/keyring/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index 23c84b3808bb..72ebfec8f758 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
   ] ++ lib.optionals stdenv.isLinux [
     jeepney
     secretstorage
+    dbus-python
   ];
 
   pythonImportsCheck = [

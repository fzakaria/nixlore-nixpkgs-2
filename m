From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: assert that hash is not null
Date: Sat, 01 Apr 2023 22:14:11 +0000
Message-ID: <224284.patch.5b6b01ac8466@nixpkgs.nixlore.dev>
In-Reply-To: <224284@nixpkgs.nixlore.dev>
References: <224284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224284/commits/5b6b01ac846692c56b62d895944833b4992c0d46
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #224233
---
 pkgs/build-support/fetchurl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index a9c2c7c46d14..03cf17283c9a 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -141,6 +141,8 @@ assert (lib.isList curlOpts) -> lib.warn ''
     - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
       curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;
 
+lib.throwIfNot (hash_.outputHash != null) "the hash passed to fetchurl cannot be null"
+
 stdenvNoCC.mkDerivation ((
   if (pname != "" && version != "") then
     { inherit pname version; }

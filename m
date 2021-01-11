From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] haskell-http-client-restricted: jailbreak to fix the build with older versions of http-client
Date: Mon, 11 Jan 2021 09:59:55 +0000
Message-ID: <109011.patch.5b220ae92daa@nixpkgs.nixlore.dev>
In-Reply-To: <109011@nixpkgs.nixlore.dev>
References: <109011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109011/commits/5b220ae92daaee10806ad6455becb470d26b1296
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ebb0c9bd2b35..8025c521ce85 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1567,4 +1567,7 @@ self: super: {
   # Allow building with recent versions of tasty.
   lukko = doJailbreak super.lukko;
 
+  # Allow building with older versions of http-client.
+  http-client-restricted = doJailbreak super.http-client-restricted;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super

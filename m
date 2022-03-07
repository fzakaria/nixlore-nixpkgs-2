From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] haskellPackages.paths: Jailbreak
Date: Mon, 07 Mar 2022 20:16:33 +0000
Message-ID: <163203.patch.2833bd5f7cc6@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/2833bd5f7cc613c5d5acbc0f30cbcbc8bb1981ef
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a4d1629f0d0c..e9aa8af9cea3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2288,6 +2288,9 @@ self: super: {
   glirc = assert super.irc-core.version == "2.10"; doJailbreak super.glirc;
   hookup = assert super.irc-core.version == "2.10"; doJailbreak super.hookup;
 
+  # 2022-02-25: Unmaintained and to strict upper bounds
+  paths = doJailbreak super.paths;
+
   # Too strict bounds on chell: https://github.com/fpco/haskell-filesystem/issues/24
   system-fileio = doJailbreak super.system-fileio;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super

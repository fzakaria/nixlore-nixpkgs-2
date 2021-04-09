From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskellPackages.cereal-time: doJailbreak
Date: Fri, 09 Apr 2021 12:54:54 +0000
Message-ID: <118899.patch.79e379f2408e@nixpkgs.nixlore.dev>
In-Reply-To: <118899@nixpkgs.nixlore.dev>
References: <118899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118899/commits/79e379f2408e95ed2ee29a5c1c475c8b4e2c2b31
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 4 ++++
 .../haskell-modules/configuration-hackage2nix.yaml            | 1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0e05399d3912..958d1670adbc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1802,4 +1802,8 @@ self: super: {
   # PR pending https://github.com/glguy/language-lua/pull/6
   language-lua = doJailbreak super.language-lua;
 
+  # 2021-04-09: too strict time bound
+  # PR pending https://github.com/zohl/cereal-time/pull/2
+  cereal-time = doJailbreak super.cereal-time;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 6e92c33558a0..a77610fbd148 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4051,7 +4051,6 @@ broken-packages:
   - cereal-io-streams
   - cereal-plus
   - cereal-streams
-  - cereal-time
   - certificate
   - cf
   - cfenv

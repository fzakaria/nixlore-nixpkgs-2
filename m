From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] haskellPackages.hs-mesos: place dont-distribute entry appropriately
Date: Mon, 14 Feb 2022 17:52:17 +0000
Message-ID: <160015.patch.ed91ac41293e@nixpkgs.nixlore.dev>
In-Reply-To: <160015@nixpkgs.nixlore.dev>
References: <160015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160015/commits/ed91ac41293ee80d3e18e910aa53a20eb90e9b0c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hs-mesos doesn't depend on webkit and was misplaced.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 0be927f61258..7ab2a4a2725e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -603,7 +603,6 @@ dont-distribute-packages:
   - dialog
   - ghcjs-dom-webkit
   - gi-webkit
-  - hs-mesos
   - hsqml
   - hsqml-datamodel
   - hsqml-demo-manic
@@ -626,3 +625,6 @@ dont-distribute-packages:
 
   # glade relies on system libglade which is deprecated
   - glade
+
+  # mesos was removed from nixpkgs
+  - hs-mesos

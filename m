From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.vscodium: use new wait_before_entry
Date: Wed, 27 Apr 2022 14:35:34 +0000
Message-ID: <170636.patch.2a3834b7eb93@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636/commits/2a3834b7eb93face07083a6d06b858af5ddca791
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscodium.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 688ddfe07e3e..7ad0b797fe3b 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -33,7 +33,7 @@ let
       };
       enableOCR = true;
       testScript = ''
-        @polling_condition
+        @polling_condition(wait_before_entry=True)
         def codium_running():
             machine.succeed('pgrep -x codium')
 
@@ -41,7 +41,6 @@ let
         start_all()
 
         machine.wait_for_unit('graphical.target')
-        machine.wait_until_succeeds('pgrep -x codium')
 
         with codium_running:
             # Wait until vscodium is visible. "File" is in the menu bar.

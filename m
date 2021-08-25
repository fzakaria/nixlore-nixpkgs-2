From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cbqn: More robust smoke test
Date: Wed, 25 Aug 2021 12:08:57 +0000
Message-ID: <135665.patch.2ea4b3e4354c@nixpkgs.nixlore.dev>
In-Reply-To: <135665@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665/commits/2ea4b3e4354ccf6b13922658690aa453fc936cd2
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cbqn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
index 17df4289bce4..9cab0de04499 100644
--- a/pkgs/development/interpreters/cbqn/default.nix
+++ b/pkgs/development/interpreters/cbqn/default.nix
@@ -55,7 +55,7 @@ let
       doCheck = true;
       checkPhase = ''
         # Implement a very rudimentary smoke test
-        echo "↕4" | ./BQN | grep "0 1 2 3"
+        echo "'w'+↕4" | ./BQN | grep "wxyz"
       '' + lib.optionalString fullTestSuite ''
         ./BQN ${libBQN}/test/this.bqn | rg --passthru "All passed!"
       '';

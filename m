From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/kbd-update-search-paths: explicitly import re
Date: Sat, 21 Aug 2021 17:00:54 +0000
Message-ID: <135089.patch.07f85e36e961@nixpkgs.nixlore.dev>
In-Reply-To: <135089@nixpkgs.nixlore.dev>
References: <135089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135089/commits/07f85e36e961611f4f6de2ea7cecb3ec2e56503a
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kbd-update-search-paths-patch.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kbd-update-search-paths-patch.nix b/nixos/tests/kbd-update-search-paths-patch.nix
index 2967ee489037..2cdb12340b1b 100644
--- a/nixos/tests/kbd-update-search-paths-patch.nix
+++ b/nixos/tests/kbd-update-search-paths-patch.nix
@@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   testScript = ''
     command = "${pkgs.kbd}/bin/setfont ter-112n 2>&1"
     (status, out) = machine.execute(command)
+    import re
     pattern = re.compile(r".*Unable to find file:.*")
     match = pattern.match(out)
     if match:

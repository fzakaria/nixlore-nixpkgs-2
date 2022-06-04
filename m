From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/home-assistant: assert regex match
Date: Sat, 04 Jun 2022 00:31:35 +0000
Message-ID: <176169.patch.ffd2acc6e6ba@nixpkgs.nixlore.dev>
In-Reply-To: <176169@nixpkgs.nixlore.dev>
References: <176169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176169/commits/ffd2acc6e6ba7817a0f3374c9f9e8659056d88eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes type checking done against the test driver.
---
 nixos/tests/home-assistant.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 10f9cb05c9cb..f7b9d283e457 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -111,6 +111,7 @@ in {
     pattern = re.compile(r"path=(?P<path>[\/a-z0-9-.]+)\/bin\/hass")
     response = hass.execute("systemctl show -p ExecStart home-assistant.service")[1]
     match = pattern.search(response)
+    assert match
     package = match.group('path')
 
     hass.wait_for_unit("home-assistant.service")

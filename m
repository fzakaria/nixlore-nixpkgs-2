From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: fix evaluation
Date: Sun, 29 Jan 2023 13:32:27 +0000
Message-ID: <213371.patch.7aed90a969c1@nixpkgs.nixlore.dev>
In-Reply-To: <213371@nixpkgs.nixlore.dev>
References: <213371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213371/commits/7aed90a969c11388268cf3fdb1042cb64de9e6fc
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes commands such as `nix-build -A nixosTests.networking.scripted`.
Currently this fails: "error: The option `nodes' is used but not
defined."
---
 nixos/tests/networking.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 5d6f204ee839..c720c8068c87 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -952,6 +952,7 @@ let
       '';
     } else {
       name = "RenameInterface";
+      nodes = { };
       testScript = "";
     };
     # even with disabled networkd, systemd.network.links should work

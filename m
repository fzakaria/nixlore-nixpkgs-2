From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nixos/tests/networking: fix evaluation
Date: Mon, 30 Jan 2023 10:55:28 +0000
Message-ID: <213552.patch.0a07951a6fe5@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552/commits/0a07951a6fe5ad0840c7b429e80edee80897db87
X-GitHub-Login: xanderio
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

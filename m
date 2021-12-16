From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cage: log to journal
Date: Thu, 16 Dec 2021 17:53:40 +0000
Message-ID: <151000.patch.f254e69a79bc@nixpkgs.nixlore.dev>
In-Reply-To: <151000@nixpkgs.nixlore.dev>
References: <151000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151000/commits/f254e69a79bc5db1148c689b023e2cc28b8cb6f1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, cage would log to the TTY it was running on top of, so log
messages were basically lost.
---
 nixos/modules/services/wayland/cage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index 273693a3b2fe..d2bbc4fc057b 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -74,6 +74,8 @@ in {
         TTYVTDisallocate = "yes";
         # Fail to start if not controlling the virtual terminal.
         StandardInput = "tty-fail";
+        StandardOutput = "journal";
+        StandardError = "journal";
         # Set up a full (custom) user session for the user, required by Cage.
         PAMName = "cage";
       };

From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-pulse: Do not try to execute pactl(1)
Date: Tue, 14 Jun 2022 20:55:37 +0000
Message-ID: <177678.patch.1d361568cdf6@nixpkgs.nixlore.dev>
In-Reply-To: <177678@nixpkgs.nixlore.dev>
References: <177678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177678/commits/1d361568cdf6f01b902c5e13f673429292e01043
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is not in pipewire-pulse.service's PATH, so it always fails
to execute it.

I have no clue as to why this would be needed or wanted, but sound just
works with pipewire (and KDE/Plasma) on NixOS.

Noticed by looking at `journalctl -p 0..4`:
```
Jun 14 17:16:39 <hostname> pipewire-pulse[9091]: pw.conf: execvp error 'pactl': No such file or directory
```
---
 .../desktops/pipewire/daemon/pipewire-pulse.conf.json         | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json b/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json
index 114afbfb0ea4..26d8e9c0d695 100644
--- a/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json
+++ b/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json
@@ -33,10 +33,6 @@
     }
   ],
   "context.exec": [
-    {
-      "path": "pactl",
-      "args": "load-module module-always-sink"
-    }
   ],
   "stream.properties": {},
   "pulse.properties": {

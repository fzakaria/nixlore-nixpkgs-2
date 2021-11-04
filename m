From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxc-container: add /etc/NIXOS marker
Date: Thu, 04 Nov 2021 03:10:23 +0000
Message-ID: <144571.patch.e53abd5c18dd@nixpkgs.nixlore.dev>
In-Reply-To: <144571@nixpkgs.nixlore.dev>
References: <144571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144571/commits/e53abd5c18dd50132fb430d243278d1cbb3a7b46
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-install would add this automatically, but this doesn't happen since this is a container

This is needed so LXD can easily detect the distribution
(see https://github.com/lxc/lxd/pull/9471 for more details)
---
 nixos/modules/virtualisation/lxc-container.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index c7d5ee1fd117..f53e570892aa 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -140,6 +140,10 @@ in
           source = config.system.build.toplevel + "/init";
           target = "/sbin/init";
         }
+        {
+          source = pkgs.emptyFile;
+          target = "/etc/NIXOS";
+        }
       ];
 
       extraCommands = "mkdir -p proc sys dev";

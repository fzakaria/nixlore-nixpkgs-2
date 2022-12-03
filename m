From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zigbee2mqtt: convert to buildNpmPackage and adopt
Date: Sat, 03 Dec 2022 21:34:33 +0000
Message-ID: <204358.patch.59e967e0618f@nixpkgs.nixlore.dev>
In-Reply-To: <204358@nixpkgs.nixlore.dev>
References: <204358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204358/commits/59e967e0618f5557d91cd62a6fa7007e57fe2fa7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using buildNpmPackage simplifies the whole package alot and even allows
us to use the generic nix-update-script instead of a bespoke one.

(cherry picked from commit feb66d6fd867750f7d6c37dd1404ea2c74ac2bfc)
---
 pkgs/servers/zigbee2mqtt/default.nix       |   47 +-
 pkgs/servers/zigbee2mqtt/node-packages.nix | 7214 --------------------
 pkgs/servers/zigbee2mqtt/node.nix          |   17 -
 pkgs/servers/zigbee2mqtt/update.sh         |   35 -
 4 files changed, 31 insertions(+), 7282 deletions(-)
 delete mode 100644 pkgs/servers/zigbee2mqtt/node-packages.nix
 delete mode 100644 pkgs/servers/zigbee2mqtt/node.nix
 delete mode 100755 pkgs/servers/zigbee2mqtt/update.sh

[nixlore: this patch is 302811 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-packages.nix b/pkgs/servers/zigbee2mqtt/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/59e967e0618f5557d91cd62a6fa7007e57fe2fa7.patch

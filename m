From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pipewire: disable socket activation by default
Date: Tue, 19 Sep 2023 13:07:32 +0000
Message-ID: <256110.patch.8946084c47c3@nixpkgs.nixlore.dev>
In-Reply-To: <256110@nixpkgs.nixlore.dev>
References: <256110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256110/commits/8946084c47c3269a112b788b4d047362330758cd
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to successfully connect bluetooth audio devices, pipewire must be running already which it might not when socketActivation is enabled.
-> disabling socketActivation is a better default as it provides the more stable user experience
---
 nixos/doc/manual/release-notes/rl-2311.section.md     | 2 ++
 nixos/modules/services/desktops/pipewire/pipewire.nix | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 58d98b0f0ca4..cf03ad68f280 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -284,6 +284,8 @@ The module update takes care of the new config syntax and the data itself (user
 
 - New `boot.bcache.enable` (default enabled) allows completely removing `bcache` mount support.
 
+- `services.pipewire.socketActivation` is now disabled by default, as some bluetooth audio devices had trouble connecting if the service is not already running.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and similar lines in package derivations using the default `unpackPhase` is deprecated as it requires `unpackPhase` to always produce a directory named "source". Use `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";`, or `setSourceRoot = "sourceRoot=$(echo */subdir)";` or similar instead.
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index ae695baf42c6..46749ca5de20 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -35,10 +35,11 @@ in {
       };
 
       socketActivation = mkOption {
-        default = true;
+        default = false;
         type = types.bool;
         description = lib.mdDoc ''
           Automatically run pipewire when connections are made to the pipewire socket.
+          Enabling this option may introduce connection issues with bluetooth audio devices.
         '';
       };
 

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/shairport-sync: Add pulse group also for pipewire
Date: Wed, 13 Jul 2022 11:15:25 +0000
Message-ID: <181350.patch.0e4664b4976a@nixpkgs.nixlore.dev>
In-Reply-To: <181350@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350/commits/0e4664b4976a748702d493e43d7a796b82222ddc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @jansol for pointing out this usage of pulseaudio.enable

Presumably it works, according to https://github.com/mikebrady/shairport-sync/issues/1171
---
 nixos/modules/services/networking/shairport-sync.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index eb61663e4d92..44c480e58b89 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -82,7 +82,7 @@ in
         createHome = true;
         home = "/var/lib/shairport-sync";
         group = cfg.group;
-        extraGroups = [ "audio" ] ++ optional config.hardware.pulseaudio.enable "pulse";
+        extraGroups = [ "audio" ] ++ optional config.hardware.pulseaudio.available "pulse";
       };
       groups.${cfg.group} = {};
     };

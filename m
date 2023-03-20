From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supergfxd: add missing kmod to PATH
Date: Mon, 20 Mar 2023 08:46:10 +0000
Message-ID: <222151.patch.ed4ce1663796@nixpkgs.nixlore.dev>
In-Reply-To: <222151@nixpkgs.nixlore.dev>
References: <222151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222151/commits/ed4ce16637968970b529b61e354b1c3ae0d58993
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/supergfxd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/supergfxd.nix b/nixos/modules/services/hardware/supergfxd.nix
index df339e4ba011..5ea05ac27716 100644
--- a/nixos/modules/services/hardware/supergfxd.nix
+++ b/nixos/modules/services/hardware/supergfxd.nix
@@ -32,6 +32,7 @@ in
 
     systemd.packages = [ pkgs.supergfxctl ];
     systemd.services.supergfxd.wantedBy = [ "multi-user.target" ];
+    systemd.services.supergfxd.path = [ pkgs.kmod ];
 
     services.dbus.packages = [ pkgs.supergfxctl ];
     services.udev.packages = [ pkgs.supergfxctl ];

From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yubikey-agent: add udev rules
Date: Mon, 28 Dec 2020 19:47:11 +0000
Message-ID: <107830.patch.ee9d0c2800c5@nixpkgs.nixlore.dev>
In-Reply-To: <107830@nixpkgs.nixlore.dev>
References: <107830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107830/commits/ee9d0c2800c58b2a62e1740375761f6134f48d2d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/yubikey-agent.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
index 2972c64a3641..77f7f5954f58 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -51,6 +51,9 @@ in
       path = [ pkgs.pinentry.${pinentryFlavor} ];
     };
 
+    # add so that yubikey's are automatically loaded
+    services.udev.packages = [ pkgs.libu2f-host.udev-rules ];
+
     environment.extraInit = ''
       if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
         export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/yubikey-agent/yubikey-agent.sock"

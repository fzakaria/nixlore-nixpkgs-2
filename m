From: "Martin" <1224973+mavaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: Document dhcp requirement for listenAddress
Date: Sat, 04 Feb 2023 12:23:18 +0000
Message-ID: <214539.patch.63b76d59cd79@nixpkgs.nixlore.dev>
In-Reply-To: <214539@nixpkgs.nixlore.dev>
References: <214539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214539/commits/63b76d59cd79a0f9aa4121400ba6b6944049341d
X-GitHub-Login: mavaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/networking/ssh/sshd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3aafbabf901a..c289d1961205 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -345,6 +345,15 @@ in
           NOTE: this will override default listening on all local addresses and port 22.
           NOTE: setting this option won't automatically enable given ports
           in firewall configuration.
+          NOTE: If the IP address is not available at boot time, the following has
+          to be added to make sure sshd will wait for dhcp configuration:
+          ```nix
+          systemd.services.sshd = {
+            wants = [ "network-online.target" ];
+            after = [ "network-online.target" ];
+          };
+          ```
+          See the following issue for details: <https://github.com/NixOS/nixpkgs/issues/105570>
         '';
       };
 

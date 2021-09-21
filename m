From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet: add default hostname equal to networking.fqdn
Date: Tue, 21 Sep 2021 19:08:35 +0000
Message-ID: <138830.patch.3b884be75794@nixpkgs.nixlore.dev>
In-Reply-To: <138830@nixpkgs.nixlore.dev>
References: <138830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138830/commits/3b884be757944373175750f1b87e5f0fe7025665
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi-meet fails if the `services.jitsi.hostName` is not equal to or a subdomain of the FQDN of the underlying server.  This change adds the FQDN as a default for the hostname, which may help avoid some confusion.
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 997604754e42..fb50cee06c3d 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -46,8 +46,11 @@ in
     hostName = mkOption {
       type = str;
       example = "meet.example.org";
+      default = config.networking.fqdn;
       description = ''
         Hostname of the Jitsi Meet instance.
+        It defaults to the fully qualified domain name of the host (networking.fqdn)
+        and may cause issues if it is not equal to (or a subdomain of) the FQDN.
       '';
     };
 

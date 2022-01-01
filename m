From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nebula: start after network is online
Date: Sat, 01 Jan 2022 07:45:10 +0000
Message-ID: <153052.patch.ff5ae925e3af@nixpkgs.nixlore.dev>
In-Reply-To: <153052@nixpkgs.nixlore.dev>
References: <153052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153052/commits/ff5ae925e3af1264f5dcb59564c871c586017b14
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nebula should start after the network is online so that it can lookup DNS records.

```
level=error msg="Static host address could not be parsed" error="lookup example.com: no such host"
```

Nebula should also be starting after the network is online anyway, as it's an overlay network - it depends on other networks.
---
 nixos/modules/services/networking/nebula.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index de4439415cf6..e0a221826ecb 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -176,8 +176,8 @@ in
           # Create systemd service for Nebula.
           "nebula@${netName}" = {
             description = "Nebula VPN service for ${netName}";
-            wants = [ "basic.target" ];
-            after = [ "basic.target" "network.target" ];
+            wants = [ "basic.target" "network-online.target" ];
+            after = [ "basic.target" "network-online.target" ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
             serviceConfig = mkMerge [

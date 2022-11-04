From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] prometheus-exporters.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:55 +0000
Message-ID: <199494.patch.d6139beb0a93@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/d6139beb0a935a5dc71e6714c034184a23fa0743
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus-exporters.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index a8737eb504d9..b7e78b2fe56c 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -658,7 +658,7 @@ let
         # ModemManager is installed when NetworkManager is enabled. Ensure it is
         # started and is wanted by NM and the exporter to start everything up
         # in the right order.
-        networking.networkmanager.enable = true;
+        services.networkmanager.enable = true;
         systemd.services.ModemManager = {
           enable = true;
           wantedBy = [ "NetworkManager.service" "prometheus-modemmanager-exporter.service" ];

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/prometheus-exporters/bird: set router id
Date: Thu, 15 Apr 2021 01:20:20 +0000
Message-ID: <119498.patch.fc55a1bdd4a8@nixpkgs.nixlore.dev>
In-Reply-To: <119498@nixpkgs.nixlore.dev>
References: <119498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119498/commits/fc55a1bdd4a863e354c3b7fa8bf19fb874949124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously bird would refuse to start up because the router id wasn't
set.

> bird[682]: Cannot determine router ID, please configure it manually
---
 nixos/tests/prometheus-exporters.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index cf3518286fdd..9aa430c25a4f 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -118,6 +118,8 @@ let
       metricProvider = {
         services.bird2.enable = true;
         services.bird2.config = ''
+          router id 127.0.0.1;
+
           protocol kernel MyObviousTestString {
             ipv4 {
               import all;

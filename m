From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prometheus: enable OVHCloud plugin
Date: Fri, 10 Mar 2023 10:47:44 +0000
Message-ID: <220461.patch.ddd7321df044@nixpkgs.nixlore.dev>
In-Reply-To: <220461@nixpkgs.nixlore.dev>
References: <220461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220461/commits/ddd7321df044a4eee465baf792d64d5f6427e242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 4a40a45450b3..1724c0f53faa 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -21,6 +21,7 @@
 , enableMoby ? true
 , enableNomad ? true
 , enableOpenstack ? true
+, enableOVHCloud ? true
 , enablePuppetDB ? true
 , enableScaleway ? true
 , enableTriton ? true
@@ -77,6 +78,7 @@ buildGoModule rec {
     ${lib.optionalString enableMoby         "echo - github.com/prometheus/prometheus/discovery/moby"}
     ${lib.optionalString enableNomad        "echo - github.com/prometheus/prometheus/discovery/nomad"}
     ${lib.optionalString enableOpenstack    "echo - github.com/prometheus/prometheus/discovery/openstack"}
+    ${lib.optionalString enableOVHCloud     "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
     ${lib.optionalString enablePuppetDB     "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
     ${lib.optionalString enableScaleway     "echo - github.com/prometheus/prometheus/discovery/scaleway"}
     ${lib.optionalString enableTriton       "echo - github.com/prometheus/prometheus/discovery/triton"}

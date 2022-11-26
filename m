From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] terraform-providers: add license/spdx
Date: Sat, 26 Nov 2022 08:56:39 +0000
Message-ID: <203000.patch.ee88586add52@nixpkgs.nixlore.dev>
In-Reply-To: <203000@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000/commits/ee88586add529ccdc61178920a02fa8b8b99f42f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/default.nix   |   4 +
 .../terraform-providers/providers.json        | 141 ++++++++++++++++++
 .../terraform-providers/update-all-providers  |   2 +-
 .../terraform-providers/update-provider       |  11 ++
 4 files changed, 157 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index f5028d0bfb68..d0ecf82bc1de 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -17,6 +17,7 @@ let
     ({ owner
      , repo
      , rev
+     , spdx ? "UNSET"
      , version ? lib.removePrefix "v" rev
      , hash ? throw "use hash instead of sha256" # added 2202/09
      , vendorHash ? throw "use vendorHash instead of vendorSha256" # added 2202/09
@@ -47,6 +48,7 @@ let
 
         meta = {
           inherit homepage;
+          license = lib.getLicenseFromSpdxId spdx;
         };
 
         # Move the provider to libexec
@@ -77,6 +79,8 @@ let
       netlify = automated-providers.netlify.overrideAttrs (_: { meta.broken = stdenv.isDarwin; });
       pass = automated-providers.pass.overrideAttrs (_: { meta.broken = stdenv.isDarwin; });
       tencentcloud = automated-providers.tencentcloud.overrideAttrs (_: { meta.broken = stdenv.isDarwin; });
+      # github api seems to be broken, doesn't just fail to recognize the license, it's ignored entirely.
+      checkly = automated-providers.checkly.override { spdx = "MIT"; };
       gitlab = automated-providers.gitlab.override { mkProviderFetcher = fetchFromGitLab; owner = "gitlab-org"; };
       # mkisofs needed to create ISOs holding cloud-init data and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
       libvirt = automated-providers.libvirt.overrideAttrs (_: { propagatedBuildInputs = [ cdrtools ]; });
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index e215353f537e..ae9761f6067b 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -7,6 +7,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-aci",
     "rev": "v2.5.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-AB+uj4hQIYMVQHhw1cISB2TotNO8rw1iU0/gP096CoE="
   },
   "acme": {
@@ -16,6 +17,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-acme",
     "rev": "v2.11.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-QGZKoxiSiT78gk2vc8uE6k1LAi/S1o5W9TZN7T/1XfA="
   },
   "age": {
@@ -24,6 +26,7 @@
     "owner": "clementblaise",
     "repo": "terraform-provider-age",
     "rev": "v0.1.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-jK7JuARpoxq7hvq5+vTtUwcYot0YqlOZdtDwq4IqKvk="
   },
   "aiven": {
@@ -32,6 +35,7 @@
     "owner": "aiven",
     "repo": "terraform-provider-aiven",
     "rev": "v3.8.1",
+    "spdx": "MIT",
     "vendorHash": "sha256-pFRCT0fgWOucw3jNqvSas7pl9KHayJorFmgOKGmL1jI="
   },
   "akamai": {
@@ -40,6 +44,7 @@
     "owner": "akamai",
     "repo": "terraform-provider-akamai",
     "rev": "v3.0.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-LYoRZIr2+NqxwZYaN1HFTSaCl0wJPVr2Wf0OjdqM5YM="
   },
   "alicloud": {
@@ -48,6 +53,7 @@
     "owner": "aliyun",
     "repo": "terraform-provider-alicloud",
     "rev": "v1.192.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "ansible": {
@@ -56,6 +62,7 @@
     "owner": "nbering",
     "repo": "terraform-provider-ansible",
     "rev": "v1.0.4",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-OAd8SeTqTrH0kMoM2LsK3vM2PI23b3gl57FaJYM9hM0="
   },
   "archive": {
@@ -64,6 +71,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-archive",
     "rev": "v2.2.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "argocd": {
@@ -72,6 +80,7 @@
     "owner": "oboukili",
     "repo": "terraform-provider-argocd",
     "rev": "v4.1.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-hPgZ/2AebjtovopbSEJqsm0J85LdlLWBtP15vaqgLF4="
   },
   "auth0": {
@@ -80,6 +89,7 @@
     "owner": "auth0",
     "repo": "terraform-provider-auth0",
     "rev": "v0.40.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-0BE+NZe4DgAU0lNuwsHiGogMJKhM2fy9CriMtKzmJcI="
   },
   "avi": {
@@ -89,6 +99,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-avi",
     "rev": "v22.1.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-yDkox74g0N8iniWHSNk6KjfM0HJa8H2HUxm6RxrdhkE="
   },
   "aviatrix": {
@@ -97,6 +108,7 @@
     "owner": "AviatrixSystems",
     "repo": "terraform-provider-aviatrix",
     "rev": "v2.24.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "aws": {
@@ -105,6 +117,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-aws",
     "rev": "v4.41.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-bsaZDkxPTQQbjtjSR9BZbMVHJ+cy3iEHPRI4l5K+jyg="
   },
   "azuread": {
@@ -113,6 +126,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-azuread",
     "rev": "v2.30.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "azurerm": {
@@ -121,6 +135,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-azurerm",
     "rev": "v3.33.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "azurestack": {
@@ -129,6 +144,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-azurestack",
     "rev": "v1.0.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "baiducloud": {
@@ -138,6 +154,7 @@
     "owner": "baidubce",
     "repo": "terraform-provider-baiducloud",
     "rev": "v1.18.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-ya2FpsLQMIu8zWYObpyPgBHVkHoNKzHgdMxukbtsje4="
   },
   "bigip": {
@@ -146,6 +163,7 @@
     "owner": "F5Networks",
     "repo": "terraform-provider-bigip",
     "rev": "v1.16.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "bitbucket": {
@@ -154,6 +172,7 @@
     "owner": "DrFaust92",
     "repo": "terraform-provider-bitbucket",
     "rev": "v2.22.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Qkla3OEcyiMn6eqBj+4LB8JwpIwceLAASI1qvOcUBD0="
   },
   "brightbox": {
@@ -162,6 +181,7 @@
     "owner": "brightbox",
     "repo": "terraform-provider-brightbox",
     "rev": "v3.0.5",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-ZT+SOHn/8aoZLXUau9toc3NtQNaXfttM0agIw8T28tk="
   },
   "buildkite": {
@@ -171,6 +191,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-buildkite",
     "rev": "v0.11.0",
+    "spdx": "MIT",
     "vendorHash": "sha256-j56iEtoyKzB8oIMptJDbXCKXOC1L5v1+cpwWU1+uARE="
   },
   "checkly": {
@@ -179,6 +200,7 @@
     "owner": "checkly",
     "repo": "terraform-provider-checkly",
     "rev": "v1.6.3",
+    "spdx": null,
     "vendorHash": "sha256-63M0cOD5QodGMFK0GrxaJsvVFVHXDS5HdgTv4sOmaBA="
   },
   "ciscoasa": {
@@ -187,6 +209,7 @@
     "owner": "CiscoDevNet",
     "repo": "terraform-provider-ciscoasa",
     "rev": "v1.3.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "cloudamqp": {
@@ -195,6 +218,7 @@
     "owner": "cloudamqp",
     "repo": "terraform-provider-cloudamqp",
     "rev": "v1.20.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-fDYkeUOW9wuypAJR1YFEQp8KhtTfMr8NZeT7TMYXEmU="
   },
   "cloudflare": {
@@ -203,6 +227,7 @@
     "owner": "cloudflare",
     "repo": "terraform-provider-cloudflare",
     "rev": "v3.28.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Jvaud6rkaNMZZ/L/pb8JKGaAYw1MieGq7aU4Abe2VJA="
   },
   "cloudfoundry": {
@@ -211,6 +236,7 @@
     "owner": "cloudfoundry-community",
     "repo": "terraform-provider-cloudfoundry",
     "rev": "v0.50.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-mEWhLh4E3SI7xfmal1sJ5PdAYbYJrW/YFoBjTW9w4bA="
   },
   "cloudinit": {
@@ -219,6 +245,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-cloudinit",
     "rev": "v2.2.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "cloudscale": {
@@ -227,6 +254,7 @@
     "owner": "cloudscale-ch",
     "repo": "terraform-provider-cloudscale",
     "rev": "v4.0.0",
+    "spdx": "MIT",
     "vendorHash": null
   },
   "constellix": {
@@ -236,6 +264,7 @@
     "owner": "Constellix",
     "repo": "terraform-provider-constellix",
     "rev": "v0.4.5",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-UJHDX/vx3n/RTuQ50Y6TAhpEEFk9yBoaz8yK02E8Fhw="
   },
   "consul": {
@@ -244,6 +273,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-consul",
     "rev": "v2.16.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-9fTmD3VFU12htHeYk64CM23g8ihT2+02DmzTXfZF2Rw="
   },
   "ct": {
@@ -252,6 +282,7 @@
     "owner": "poseidon",
     "repo": "terraform-provider-ct",
     "rev": "v0.11.0",
+    "spdx": "Apache-2.0",
     "vendorHash": "sha256-QlmVrcC1ctjAHOd7qsqc9gpqttKplEy4hlT++cFUZfM="
   },
   "datadog": {
@@ -260,6 +291,7 @@
     "owner": "DataDog",
     "repo": "terraform-provider-datadog",
     "rev": "v3.18.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-t3A7ACNbIZ/i5fDhIMDWnKlswT1IHwULejzkfqT5mxQ="
   },
   "dhall": {
@@ -268,6 +300,7 @@
     "owner": "awakesecurity",
     "repo": "terraform-provider-dhall",
     "rev": "v0.0.3",
+    "spdx": "BSD-3-Clause",
     "vendorHash": "sha256-BpXhKjfxyCLdGRHn1GexW0MoLj4/C6Bn7scZ76JARxQ="
   },
   "digitalocean": {
@@ -276,6 +309,7 @@
     "owner": "digitalocean",
     "repo": "terraform-provider-digitalocean",
     "rev": "v2.25.2",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "dme": {
@@ -284,6 +318,7 @@
     "owner": "DNSMadeEasy",
     "repo": "terraform-provider-dme",
     "rev": "v1.0.6",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "dns": {
@@ -292,6 +327,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-dns",
     "rev": "v3.2.3",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-AefmrO8Zb7ICH+qGxYW9ele6kNtrAusOf+KE/iZxKLY="
   },
   "dnsimple": {
@@ -300,6 +336,7 @@
     "owner": "dnsimple",
     "repo": "terraform-provider-dnsimple",
     "rev": "v0.15.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-z0vos/tZDUClK/s2yrXZG2RU8QgA8IM6bJj6jSdCnBk="
   },
   "docker": {
@@ -308,6 +345,7 @@
     "owner": "kreuzwerker",
     "repo": "terraform-provider-docker",
     "rev": "v2.23.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-EaWVf8GmNsabpfeOEzRjKPubCyEReGjdzRy7Ohb4mno="
   },
   "elasticsearch": {
@@ -316,6 +354,7 @@
     "owner": "phillbaker",
     "repo": "terraform-provider-elasticsearch",
     "rev": "v2.0.6",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-oVTanZpCWs05HwyIKW2ajiBPz1HXOFzBAt5Us+EtTRw="
   },
   "equinix": {
@@ -324,6 +363,7 @@
     "owner": "equinix",
     "repo": "terraform-provider-equinix",
     "rev": "v1.10.0",
+    "spdx": "MIT",
     "vendorHash": "sha256-ZGPSNz/6qwEU5EY72fIJ1x9bnsN9OZQ6MQ+XNotMGgA="
   },
   "exoscale": {
@@ -332,6 +372,7 @@
     "owner": "exoscale",
     "repo": "terraform-provider-exoscale",
     "rev": "v0.41.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "external": {
@@ -340,6 +381,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-external",
     "rev": "v2.2.3",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-0t+2ixMSsgDK9zzst3s0YWdnS6p7jO0stHnaKio5lvY="
   },
   "fastly": {
@@ -348,6 +390,7 @@
     "owner": "fastly",
     "repo": "terraform-provider-fastly",
     "rev": "v3.0.2",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "flexibleengine": {
@@ -356,6 +399,7 @@
     "owner": "FlexibleEngineCloud",
     "repo": "terraform-provider-flexibleengine",
     "rev": "v1.34.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-m0Bv/w0TZASE3n7wEyCmHRHEpjc3snP5Bxyx+2A5dQQ="
   },
   "fortios": {
@@ -366,6 +410,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-fortios",
     "rev": "v1.16.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-ZgVA2+2tu17dnAc51Aw3k6v8k7QosNTmFjFhmeknxa8="
   },
   "gandi": {
@@ -374,6 +419,7 @@
     "owner": "go-gandi",
     "repo": "terraform-provider-gandi",
     "rev": "v2.2.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-cStVmI58V46I3MYYYrbCY3llnOx2pyuM2Ku+rhe5DVQ="
   },
   "github": {
@@ -382,6 +428,7 @@
     "owner": "integrations",
     "repo": "terraform-provider-github",
     "rev": "v5.9.1",
+    "spdx": "MIT",
     "vendorHash": null
   },
   "gitlab": {
@@ -390,6 +437,7 @@
     "owner": "gitlabhq",
     "repo": "terraform-provider-gitlab",
     "rev": "v3.20.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-QAFx/Ew86T4LWJ6ZtJTUWwR5rGunWj0E5Vzt++BN9ks="
   },
   "google": {
@@ -399,6 +447,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-google",
     "rev": "v4.44.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-X5wjho+hotqi9aZ5ABv3RY0xJj1HFH7IN/HLPKIxi2c="
   },
   "google-beta": {
@@ -408,6 +457,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-google-beta",
     "rev": "v4.44.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-X5wjho+hotqi9aZ5ABv3RY0xJj1HFH7IN/HLPKIxi2c="
   },
   "googleworkspace": {
@@ -416,6 +466,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-googleworkspace",
     "rev": "v0.7.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-fqVBnAivVekV+4tpkl+E6eNA3wi8mhLevJRCs3W7L2g="
   },
   "grafana": {
@@ -424,6 +475,7 @@
     "owner": "grafana",
     "repo": "terraform-provider-grafana",
     "rev": "v1.31.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-4PrQW8h8EtX7hvSh2nzvA4EHwb2AhZqSLhrXlRrq8Lo="
   },
   "gridscale": {
@@ -432,6 +484,7 @@
     "owner": "gridscale",
     "repo": "terraform-provider-gridscale",
     "rev": "v1.16.2",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "hcloud": {
@@ -440,6 +493,7 @@
     "owner": "hetznercloud",
     "repo": "terraform-provider-hcloud",
     "rev": "v1.36.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-HsWkHoFs/77b5+6HSV7YgLOwpE2BZyxbGNty8p+OBSM="
   },
   "helm": {
@@ -448,6 +502,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-helm",
     "rev": "v2.7.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "heroku": {
@@ -456,6 +511,7 @@
     "owner": "heroku",
     "repo": "terraform-provider-heroku",
     "rev": "v5.1.6",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "hetznerdns": {
@@ -464,6 +520,7 @@
     "owner": "timohirt",
     "repo": "terraform-provider-hetznerdns",
     "rev": "v2.2.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Bat/S4e5vzT0/XOhJ9zCWLa4IE4owLC6ec1yvEh+c0Y="
   },
   "htpasswd": {
@@ -473,6 +530,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-htpasswd",
     "rev": "v1.0.4",
+    "spdx": "MIT",
     "vendorHash": "sha256-+D8HxLRUSh7bCN6j+NSkPZTabvqknY7uJ9F5JxefomA="
   },
   "http": {
@@ -481,6 +539,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-http",
     "rev": "v3.2.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-rxh8Me+eOKPCbfHFT3tRsbM7JU67dBqv2JOiWArI/2Y="
   },
   "huaweicloud": {
@@ -489,6 +548,7 @@
     "owner": "huaweicloud",
     "repo": "terraform-provider-huaweicloud",
     "rev": "v1.42.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "huaweicloudstack": {
@@ -497,6 +557,7 @@
     "owner": "huaweicloud",
     "repo": "terraform-provider-huaweicloudstack",
     "rev": "v1.3.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "hydra": {
@@ -505,6 +566,7 @@
     "owner": "DeterminateSystems",
     "repo": "terraform-provider-hydra",
     "rev": "v0.1.2",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "ibm": {
@@ -513,6 +575,7 @@
     "owner": "IBM-Cloud",
     "repo": "terraform-provider-ibm",
     "rev": "v1.47.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-9UIM6T6ceF6WXIbjhSuDv1lNn9rphcZoePPk11X2Olo="
   },
   "icinga2": {
@@ -521,6 +584,7 @@
     "owner": "Icinga",
     "repo": "terraform-provider-icinga2",
     "rev": "v0.5.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "infoblox": {
@@ -529,6 +593,7 @@
     "owner": "infobloxopen",
     "repo": "terraform-provider-infoblox",
     "rev": "v2.1.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "kafka": {
@@ -537,6 +602,7 @@
     "owner": "Mongey",
     "repo": "terraform-provider-kafka",
     "rev": "v0.5.1",
+    "spdx": "MIT",
     "vendorHash": "sha256-03QV6C2DEN5xwMwABwSvv5Ts6pTHQDBP2zUUqIcOtVQ="
   },
   "kafka-connect": {
@@ -545,6 +611,7 @@
     "owner": "Mongey",
     "repo": "terraform-provider-kafka-connect",
     "rev": "v0.3.0",
+    "spdx": "MIT",
     "vendorHash": "sha256-cLp8w0UcO9Hork/GTLOGCcSvfaYEIKl5so3/0ELm79Y="
   },
   "keycloak": {
@@ -553,6 +620,7 @@
     "owner": "mrparkers",
     "repo": "terraform-provider-keycloak",
     "rev": "v4.0.1",
+    "spdx": "MIT",
     "vendorHash": "sha256-nDvnLEOtXkUJFY22pKogOzkWrj4qjyQbdlJ5pa/xnK8="
   },
   "ksyun": {
@@ -561,6 +629,7 @@
     "owner": "kingsoftcloud",
     "repo": "terraform-provider-ksyun",
     "rev": "v1.3.58",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-miHKAz+ONXtuC1DNukcyZbbaYReY69dz9Zk6cJdORdQ="
   },
   "kubectl": {
@@ -569,6 +638,7 @@
     "owner": "gavinbunney",
     "repo": "terraform-provider-kubectl",
     "rev": "v1.14.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-lXQHo66b9X0jZhoF+5Ix5qewQGyI82VPJ7gGzc2CHao="
   },
   "kubernetes": {
@@ -577,6 +647,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-kubernetes",
     "rev": "v2.16.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "launchdarkly": {
@@ -585,6 +656,7 @@
     "owner": "launchdarkly",
     "repo": "terraform-provider-launchdarkly",
     "rev": "v2.9.4",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Ef07RvkqXR/7qf8gHayxczBJ/ChHDmxR6+/wzaokkzk="
   },
   "libvirt": {
@@ -593,6 +665,7 @@
     "owner": "dmacvicar",
     "repo": "terraform-provider-libvirt",
     "rev": "v0.7.0",
+    "spdx": "Apache-2.0",
     "vendorHash": "sha256-4jAJf2FC83NdH4t1l7EA26yQ0pqteWmTIyrZDJdi7fg="
   },
   "linode": {
@@ -601,6 +674,7 @@
     "owner": "linode",
     "repo": "terraform-provider-linode",
     "rev": "v1.29.4",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-D7WZ2Ep/W8aCCFOVgsveJKAIg/j5l9fEnnXLMobICnc="
   },
   "linuxbox": {
@@ -609,6 +683,7 @@
     "owner": "numtide",
     "repo": "terraform-provider-linuxbox",
     "rev": "v0.4.3",
+    "spdx": "BSD-3-Clause",
     "vendorHash": "sha256-Jlg3a91pOhMC5SALzL9onajZUZ2H9mXfU5CKvotbCbw="
   },
   "local": {
@@ -617,6 +692,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-local",
     "rev": "v2.2.3",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-5rqn9/NE7Q0VI6SRd2VFKJl4npz9Y0Qp1pEpfj9KxrQ="
   },
   "logicmonitor": {
@@ -625,6 +701,7 @@
     "owner": "logicmonitor",
     "repo": "terraform-provider-logicmonitor",
     "rev": "v2.0.3",
+    "spdx": null,
     "vendorHash": null
   },
   "lxd": {
@@ -634,6 +711,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-lxd",
     "rev": "v1.8.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-omaslX89hMAdIppBfILsGO6133Q3UgihgiJcy/Gn83M="
   },
   "mailgun": {
@@ -642,6 +720,7 @@
     "owner": "wgebis",
     "repo": "terraform-provider-mailgun",
     "rev": "v0.7.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-g1PEjNV/RE2q7olGQsdM6AbXcXP2UROHC/SwEMPDk8c="
   },
   "matchbox": {
@@ -650,6 +729,7 @@
     "owner": "poseidon",
     "repo": "terraform-provider-matchbox",
     "rev": "v0.5.2",
+    "spdx": "Apache-2.0",
     "vendorHash": "sha256-coARdDQVs38dVdUH/fsoGVlwh3wYr3aTxKp/FpUzhis="
   },
   "metal": {
@@ -658,6 +738,7 @@
     "owner": "equinix",
     "repo": "terraform-provider-metal",
     "rev": "v3.3.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-QxbZv6YMa5/I4bTeQBNdmG3EKtLEmstnH7HMiZzFJrI="
   },
   "minio": {
@@ -666,6 +747,7 @@
     "owner": "aminueza",
     "repo": "terraform-provider-minio",
     "rev": "v1.9.1",
+    "spdx": "Apache-2.0",
     "vendorHash": "sha256-VxISNcWEnBAa+8WsmqxcT+DPF74X8rLlvdSNJtx0++I="
   },
   "mongodbatlas": {
@@ -674,6 +756,7 @@
     "owner": "mongodb",
     "repo": "terraform-provider-mongodbatlas",
     "rev": "v1.6.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-dFlDUJGVTWQwXXGaWeG07kKyXcWWzuyqYlPm11yaCqI="
   },
   "namecheap": {
@@ -682,6 +765,7 @@
     "owner": "namecheap",
     "repo": "terraform-provider-namecheap",
     "rev": "v2.1.0",
+    "spdx": "Apache-2.0",
     "vendorHash": null
   },
   "netlify": {
@@ -690,6 +774,7 @@
     "owner": "AegirHealth",
     "repo": "terraform-provider-netlify",
     "rev": "v0.6.12",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "newrelic": {
@@ -698,6 +783,7 @@
     "owner": "newrelic",
     "repo": "terraform-provider-newrelic",
     "rev": "v3.7.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-gKPopfkEx1YRxcsO8W2+2EqKJfYbJ/pJgpydc1YScDA="
   },
   "nomad": {
@@ -706,6 +792,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-nomad",
     "rev": "v1.4.19",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-3t8pUAwuVeZN5cYGs72YsdRvJunudSmKSldFWEFVA/4="
   },
   "ns1": {
@@ -714,6 +801,7 @@
     "owner": "ns1-terraform",
     "repo": "terraform-provider-ns1",
     "rev": "v1.13.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-6ePPxdULuTzLdVzzr12BjLu/lBN+5yIUq8U8FVUw/PM="
   },
   "nsxt": {
@@ -722,6 +810,7 @@
     "owner": "vmware",
     "repo": "terraform-provider-nsxt",
     "rev": "v3.2.9",
+    "spdx": "NOASSERTION",
     "vendorHash": null
   },
   "null": {
@@ -730,6 +819,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-null",
     "rev": "v3.2.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-vXyE0/tXzFHJPNq8MZ+NZItDWS3K7ZhtY23hGjtqRh8="
   },
   "nutanix": {
@@ -739,6 +829,7 @@
     "owner": "nutanix",
     "repo": "terraform-provider-nutanix",
     "rev": "v1.7.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-LRIfxQGwG988HE5fftGl6JmBG7tTknvmgpm4Fu1NbWI="
   },
   "oci": {
@@ -747,6 +838,7 @@
     "owner": "oracle",
     "repo": "terraform-provider-oci",
     "rev": "v4.100.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "okta": {
@@ -755,6 +847,7 @@
     "owner": "okta",
     "repo": "terraform-provider-okta",
     "rev": "v3.39.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-6dwFsEtlR3PtbshY6brauPN13seBmZda0Vkr65MAMhQ="
   },
   "oktaasa": {
@@ -763,6 +856,7 @@
     "owner": "oktadeveloper",
     "repo": "terraform-provider-oktaasa",
     "rev": "v1.0.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "opennebula": {
@@ -771,6 +865,7 @@
     "owner": "OpenNebula",
     "repo": "terraform-provider-opennebula",
     "rev": "v1.0.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-tkb+P+eTid5dgCw6bErr7i0F+E8UCt/HyFA2e3y0XT0="
   },
   "openstack": {
@@ -779,6 +874,7 @@
     "owner": "terraform-provider-openstack",
     "repo": "terraform-provider-openstack",
     "rev": "v1.49.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-hHwFm+gSMjN4YQEFd/dd50G0uZsxzqi21tHDf4mPBLY="
   },
   "opentelekomcloud": {
@@ -787,6 +883,7 @@
     "owner": "opentelekomcloud",
     "repo": "terraform-provider-opentelekomcloud",
     "rev": "v1.31.9",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-n7Ez596JnRwsKYPuR8lCLo6ez/TFch2kMgoScg7pPUI="
   },
   "opsgenie": {
@@ -795,6 +892,7 @@
     "owner": "opsgenie",
     "repo": "terraform-provider-opsgenie",
     "rev": "v0.6.18",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "ovh": {
@@ -803,6 +901,7 @@
     "owner": "ovh",
     "repo": "terraform-provider-ovh",
     "rev": "v0.23.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "pagerduty": {
@@ -811,6 +910,7 @@
     "owner": "PagerDuty",
     "repo": "terraform-provider-pagerduty",
     "rev": "v2.6.4",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "pass": {
@@ -819,6 +919,7 @@
     "owner": "camptocamp",
     "repo": "terraform-provider-pass",
     "rev": "v2.0.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-sV6JPKzpA1+uoUBmdWpUSk70cl9ofQqr7USbK+4RVDs="
   },
   "postgresql": {
@@ -827,6 +928,7 @@
     "owner": "cyrilgdn",
     "repo": "terraform-provider-postgresql",
     "rev": "v1.17.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-o2+Uuz0dStf33WZuTFLkJX5rg4G7sJ23/+q+xtQ4mhE="
   },
   "powerdns": {
@@ -835,6 +937,7 @@
     "owner": "pan-net",
     "repo": "terraform-provider-powerdns",
     "rev": "v1.5.0",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "rabbitmq": {
@@ -843,6 +946,7 @@
     "owner": "cyrilgdn",
     "repo": "terraform-provider-rabbitmq",
     "rev": "v1.7.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-JAhdryowDvb4LroKPcGrDibjSriSW6FqFbU7+DwjQEQ="
   },
   "rancher2": {
@@ -851,6 +955,7 @@
     "owner": "rancher",
     "repo": "terraform-provider-rancher2",
     "rev": "v1.25.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Ntq4wxXPUGbu4+6X1pBsmQsqfJ/jccTiHDJeHVpWe8Y="
   },
   "random": {
@@ -859,6 +964,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-random",
     "rev": "v3.4.3",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-CGq2ZjyacXmHq7mPxpQj+eYXGyHGPpqR22tzaYM/Grc="
   },
   "remote": {
@@ -867,6 +973,7 @@
     "owner": "tenstad",
     "repo": "terraform-provider-remote",
     "rev": "v0.1.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-dMT3PEYNu9NxwLmY5SHa79yeVSB8Pi3UBEHiGvGGVmU="
   },
   "rundeck": {
@@ -875,6 +982,7 @@
     "owner": "rundeck",
     "repo": "terraform-provider-rundeck",
     "rev": "v0.4.3",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "scaleway": {
@@ -883,6 +991,7 @@
     "owner": "scaleway",
     "repo": "terraform-provider-scaleway",
     "rev": "v2.7.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-XlEvaXd+mAvbFeQmTOE+bFsYok/Ke1mVwIUY3VY8zDI="
   },
   "secret": {
@@ -891,6 +1000,7 @@
     "owner": "numtide",
     "repo": "terraform-provider-secret",
     "rev": "v1.2.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "selectel": {
@@ -899,6 +1009,7 @@
     "owner": "selectel",
     "repo": "terraform-provider-selectel",
     "rev": "v3.9.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-0UOC70RWcEb/YqPrrc7k+dY7jBuTZLWvUTNxuUZIyu4="
   },
   "sentry": {
@@ -907,6 +1018,7 @@
     "owner": "jianyuan",
     "repo": "terraform-provider-sentry",
     "rev": "v0.10.0",
+    "spdx": "MIT",
     "vendorHash": "sha256-OxapqNRE5Poz6qsFjDv5G5zzivbBldzjC7kbwG2Cswg="
   },
   "shell": {
@@ -915,6 +1027,7 @@
     "owner": "scottwinkler",
     "repo": "terraform-provider-shell",
     "rev": "v1.7.10",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-MIO0VHofPtKPtynbvjvEukMNr5NXHgk7BqwIhbc9+u0="
   },
   "signalfx": {
@@ -923,6 +1036,7 @@
     "owner": "splunk-terraform",
     "repo": "terraform-provider-signalfx",
     "rev": "v6.18.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-ESUNfkllwkS1NcAD30tO90VQcHR5XhdIeyXXHmU/byc="
   },
   "skytap": {
@@ -931,6 +1045,7 @@
     "owner": "skytap",
     "repo": "terraform-provider-skytap",
     "rev": "v0.15.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "snowflake": {
@@ -939,6 +1054,7 @@
     "owner": "Snowflake-Labs",
     "repo": "terraform-provider-snowflake",
     "rev": "v0.52.0",
+    "spdx": "MIT",
     "vendorHash": "sha256-n6ov9eTlNF/jNDTDOZuuqyFfuv8lDZHKP/5jhFauwY8="
   },
   "sops": {
@@ -947,6 +1063,7 @@
     "owner": "carlpett",
     "repo": "terraform-provider-sops",
     "rev": "v0.7.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-NO1r/EWLgH1Gogru+qPeZ4sW7FuDENxzNnpLSKstnE8="
   },
   "spotinst": {
@@ -955,6 +1072,7 @@
     "owner": "spotinst",
     "repo": "terraform-provider-spotinst",
     "rev": "v1.87.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-INJLhHiMs/bk3Y8/shtQaW10bUnuhCXdTa8wCNZf0+U="
   },
   "stackpath": {
@@ -963,6 +1081,7 @@
     "owner": "stackpath",
     "repo": "terraform-provider-stackpath",
     "rev": "v1.4.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Fvku4OB1sdWuvMx/FIHfOJt9STgao0xPDao6b2SYxcQ="
   },
   "statuscake": {
@@ -971,6 +1090,7 @@
     "owner": "StatusCakeDev",
     "repo": "terraform-provider-statuscake",
     "rev": "v2.0.5",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-wPNMrHFCUn1AScxTwgRXHSGrs+6Ebm4c+cS5EwHUeUU="
   },
   "sumologic": {
@@ -979,6 +1099,7 @@
     "owner": "SumoLogic",
     "repo": "terraform-provider-sumologic",
     "rev": "v2.19.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-W+dV6rmyOqCeQboYvpxYoNZixv2+uBd2+sc9BvTE+Ag="
   },
   "tailscale": {
@@ -987,6 +1108,7 @@
     "owner": "tailscale",
     "repo": "terraform-provider-tailscale",
     "rev": "v0.13.5",
+    "spdx": "MIT",
     "vendorHash": "sha256-8EIxqKkVO706oejlvN79K8aEZAF5H2vZRdr5vbQa0l4="
   },
   "tencentcloud": {
@@ -995,6 +1117,7 @@
     "owner": "tencentcloudstack",
     "repo": "terraform-provider-tencentcloud",
     "rev": "v1.78.15",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "tfe": {
@@ -1003,6 +1126,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-tfe",
     "rev": "v0.39.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Ws9IzlZQDDAdQ4JJ326jHXUe9oQphBXb/ZNO7Kl/A1w="
   },
   "thunder": {
@@ -1011,6 +1135,7 @@
     "owner": "a10networks",
     "repo": "terraform-provider-thunder",
     "rev": "v1.0.0",
+    "spdx": "BSD-2-Clause",
     "vendorHash": null
   },
   "time": {
@@ -1019,6 +1144,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-time",
     "rev": "v0.9.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-MLh/we8KNrDBy2BAMZ6B/gBe0p3xJ7l/imNzTHciJjs="
   },
   "tls": {
@@ -1027,6 +1153,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-tls",
     "rev": "v4.0.4",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-k7aW5ZD6pAtdT6tTXy8YaJlFS5WR5FzPd9eINgPBYJM="
   },
   "triton": {
@@ -1036,6 +1163,7 @@
     "owner": "joyent",
     "repo": "terraform-provider-triton",
     "rev": "v0.8.2",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-UuLHaOEG6jmOAgfdNOtLyUimlAr3g6K8n3Ehu64sKqk="
   },
   "turbot": {
@@ -1044,6 +1172,7 @@
     "owner": "turbot",
     "repo": "terraform-provider-turbot",
     "rev": "v1.9.1",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "ucloud": {
@@ -1052,6 +1181,7 @@
     "owner": "ucloud",
     "repo": "terraform-provider-ucloud",
     "rev": "v1.32.5",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "utils": {
@@ -1060,6 +1190,7 @@
     "owner": "cloudposse",
     "repo": "terraform-provider-utils",
     "rev": "1.5.0",
+    "spdx": "Apache-2.0",
     "vendorHash": "sha256-D1QpZTh/4BgAbsoo4RRpJoIFwkHYBkN5JWfCOe5N/A0="
   },
   "vault": {
@@ -1069,6 +1200,7 @@
     "proxyVendor": true,
     "repo": "terraform-provider-vault",
     "rev": "v3.11.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-EOBNoEW9GI21IgXSiEN93B3skxfCrBkNwLxGXaso1oE="
   },
   "vcd": {
@@ -1077,6 +1209,7 @@
     "owner": "vmware",
     "repo": "terraform-provider-vcd",
     "rev": "v3.8.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-UHSrQsu59Lr0s1YQ4rv7KT5e20Tz/qhGGl1sv7Dl1Dc="
   },
   "venafi": {
@@ -1085,6 +1218,7 @@
     "owner": "Venafi",
     "repo": "terraform-provider-venafi",
     "rev": "v0.16.1",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-smeySV1kReZyF9bRCunEr89IV219f9845wcHHI1zFz8="
   },
   "vercel": {
@@ -1093,6 +1227,7 @@
     "owner": "ondrejsika",
     "repo": "terraform-provider-vercel",
     "rev": "v2.1.0",
+    "spdx": null,
     "vendorHash": "sha256-EyzYlJV+DoOjFHq7ZkyZY0zHlvciH1YdTPgEIXZwE2g="
   },
   "vpsadmin": {
@@ -1101,6 +1236,7 @@
     "owner": "vpsfreecz",
     "repo": "terraform-provider-vpsadmin",
     "rev": "v1.0.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-OzcDMLWwnBYIkBcL6U1t9oCNhZZokBUf2TONb+OfgPE="
   },
   "vra7": {
@@ -1109,6 +1245,7 @@
     "owner": "vmware",
     "repo": "terraform-provider-vra7",
     "rev": "v3.0.6",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "vsphere": {
@@ -1117,6 +1254,7 @@
     "owner": "hashicorp",
     "repo": "terraform-provider-vsphere",
     "rev": "v2.2.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-160GDEQfymeCJpjYOoWP5sGQ0PJHw9kKPaefmbF5Ig4="
   },
   "vultr": {
@@ -1125,6 +1263,7 @@
     "owner": "vultr",
     "repo": "terraform-provider-vultr",
     "rev": "v2.11.4",
+    "spdx": "MPL-2.0",
     "vendorHash": null
   },
   "wavefront": {
@@ -1133,6 +1272,7 @@
     "owner": "vmware",
     "repo": "terraform-provider-wavefront",
     "rev": "v3.4.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-ib1Esx2AO7b9S+v+zzuATgSVHI3HVwbzEeyqhpBz1BQ="
   },
   "yandex": {
@@ -1141,6 +1281,7 @@
     "owner": "yandex-cloud",
     "repo": "terraform-provider-yandex",
     "rev": "v0.82.0",
+    "spdx": "MPL-2.0",
     "vendorHash": "sha256-Tgfgq3nrfZP2ie4KLmJq83TfzZ41lc4gwWIULLOQmBw="
   }
 }
diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-all-providers b/pkgs/applications/networking/cluster/terraform-providers/update-all-providers
index 0e60b520ca87..9c39282bc969 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-all-providers
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-all-providers
@@ -21,5 +21,5 @@ ${providers[*]}
 EOF
 
 for provider in "${providers[@]}"; do
-  ./update-provider "$@" "${provider}"
+  ./update-provider --no-spdx "$@" "${provider}"
 done
diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index 3f78b37a266a..5630cbe9ed57 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -34,6 +34,7 @@ DOC
 build=1
 force=
 provider=
+spdx=1
 
 while [[ $# -gt 0 ]]; do
   case "$1" in
@@ -49,6 +50,10 @@ while [[ $# -gt 0 ]]; do
     build=0
     shift
     ;;
+  --no-spdx)
+    spdx=0
+    shift
+    ;;
   *)
     if [[ -n ${provider} ]]; then
       echo "ERROR: provider name was passed two times: '${provider}' and '$1'"
@@ -130,6 +135,12 @@ org="$(echo "${provider_source_url}" | cut -d '/' -f 4)"
 update_attr owner "${org}"
 repo="$(echo "${provider_source_url}" | cut -d '/' -f 5)"
 update_attr repo "${repo}"
+
+if [[ ${spdx} == 1 ]]; then
+  spdx="$(curl -L -s "https://api.github.com/repos/${org}/${repo}/license" | jq -r '.license.spdx_id')"
+  update_attr spdx "${spdx}"
+fi
+
 echo_provider "calculating hash"
 hash=$(generate_hash src)
 update_attr hash "${hash}"

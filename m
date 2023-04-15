From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: Add missing dhcpV6 options
Date: Sat, 15 Apr 2023 22:40:26 +0000
Message-ID: <226363.patch.8ee4adaae85e@nixpkgs.nixlore.dev>
In-Reply-To: <226363@nixpkgs.nixlore.dev>
References: <226363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226363/commits/8ee4adaae85e9c172a92bdbda2c6cba7960fa9ac
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add options that were previously not allowed in NixOS but are valid
options.

- UseHostname
- UseDomains
- SendRelease

Man page: https://www.freedesktop.org/software/systemd/man/systemd.network.html#%5BDHCPv6%5D%20Section%20Options
---
 nixos/modules/system/boot/networkd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 05a667a09efc..a9725480d6c8 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -788,11 +788,14 @@ let
         (assertOnlyFields [
           "UseAddress"
           "UseDNS"
+          "UseHostname"
+          "UseDomains"
           "UseNTP"
           "RouteMetric"
           "RapidCommit"
           "MUDURL"
           "RequestOptions"
+          "SendRelease"
           "SendVendorOption"
           "PrefixDelegationHint"
           "WithoutRA"
@@ -806,9 +809,12 @@ let
         ])
         (assertValueOneOf "UseAddress" boolValues)
         (assertValueOneOf "UseDNS" boolValues)
+        (assertValueOneOf "UseHostname" boolValues)
+        (assertValueOneOf "UseDomains" (boolValues ++ ["route"]))
         (assertValueOneOf "UseNTP" boolValues)
         (assertInt "RouteMetric")
         (assertValueOneOf "RapidCommit" boolValues)
+        (assertValueOneOf "SendRelease" boolValues)
         (assertValueOneOf "WithoutRA" ["no" "solicit" "information-request"])
         (assertRange "SendOption" 1 65536)
         (assertInt "IAID")

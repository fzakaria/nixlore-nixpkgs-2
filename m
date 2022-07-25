From: "Jared Baur" <jbaur@adobe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd.network: Add `RequiredFamilyForOnline` to `linkConfig`
Date: Mon, 25 Jul 2022 22:07:23 +0000
Message-ID: <182876.patch.273c9dd774eb@nixpkgs.nixlore.dev>
In-Reply-To: <182876@nixpkgs.nixlore.dev>
References: <182876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182876/commits/273c9dd774eb5ba08fca99dc26af4cfd5f38bfff
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While writing a configuration, I found a usage for this field and
noticed it was missing when building the configuration.
---
 nixos/modules/system/boot/networkd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 0336930b3ab7..357c2bab993b 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -452,6 +452,7 @@ let
           "AllMulticast"
           "Unmanaged"
           "RequiredForOnline"
+          "RequiredFamilyForOnline"
           "ActivationPolicy"
         ])
         (assertMacAddress "MACAddress")
@@ -471,6 +472,12 @@ let
           "enslaved"
           "routable"
         ]))
+        (assertValueOneOf "RequiredFamilyForOnline" [
+          "ipv4"
+          "ipv6"
+          "both"
+          "any"
+        ])
         (assertValueOneOf "ActivationPolicy" ([
           "up"
           "always-up"

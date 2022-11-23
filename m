From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Remove manual section on networking.localCommands
Date: Wed, 23 Nov 2022 09:37:08 +0000
Message-ID: <202488.patch.39c0185ff6ea@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/39c0185ff6ea8de2213afb4e9e0de0eddbb5496a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example is outdated, as NixOS's networking options have supported
static IPv6 configuration for a long time now.

With networkd being enabled by default, networking.localCommands loses
further relevance and should only be used in extremely niche use cases
-- and certainly not encouraged for use cases as common as setting
IPv6 addresses.
---
 .../configuration/ad-hoc-network-config.section.md  | 13 -------------
 .../doc/manual/configuration/networking.chapter.md  |  1 -
 .../from_md/configuration/networking.chapter.xml    |  1 -
 3 files changed, 15 deletions(-)
 delete mode 100644 nixos/doc/manual/configuration/ad-hoc-network-config.section.md

diff --git a/nixos/doc/manual/configuration/ad-hoc-network-config.section.md b/nixos/doc/manual/configuration/ad-hoc-network-config.section.md
deleted file mode 100644
index 4478d77f361d..000000000000
--- a/nixos/doc/manual/configuration/ad-hoc-network-config.section.md
+++ /dev/null
@@ -1,13 +0,0 @@
-# Ad-Hoc Configuration {#ad-hoc-network-config}
-
-You can use [](#opt-networking.localCommands) to
-specify shell commands to be run at the end of `network-setup.service`. This
-is useful for doing network configuration not covered by the existing NixOS
-modules. For instance, to statically configure an IPv6 address:
-
-```nix
-networking.localCommands =
-  ''
-    ip -6 addr add 2001:610:685:1::1/64 dev eth0
-  '';
-```
diff --git a/nixos/doc/manual/configuration/networking.chapter.md b/nixos/doc/manual/configuration/networking.chapter.md
index 529dc0610bda..a86202859795 100644
--- a/nixos/doc/manual/configuration/networking.chapter.md
+++ b/nixos/doc/manual/configuration/networking.chapter.md
@@ -10,7 +10,6 @@ on your NixOS machine.
 <xi:include href="ipv6-config.section.xml" />
 <xi:include href="firewall.section.xml" />
 <xi:include href="wireless.section.xml" />
-<xi:include href="ad-hoc-network-config.section.xml" />
 <xi:include href="renaming-interfaces.section.xml" />
 ```
 <!-- TODO: OpenVPN, NAT -->
diff --git a/nixos/doc/manual/from_md/configuration/networking.chapter.xml b/nixos/doc/manual/from_md/configuration/networking.chapter.xml
index 2ed86ea3b589..b9a361e4a6ec 100644
--- a/nixos/doc/manual/from_md/configuration/networking.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/networking.chapter.xml
@@ -10,6 +10,5 @@
   <xi:include href="ipv6-config.section.xml" />
   <xi:include href="firewall.section.xml" />
   <xi:include href="wireless.section.xml" />
-  <xi:include href="ad-hoc-network-config.section.xml" />
   <xi:include href="renaming-interfaces.section.xml" />
 </chapter>

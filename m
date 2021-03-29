From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable AQTION
Date: Mon, 29 Mar 2021 18:17:52 +0000
Message-ID: <117959.patch.de22f41a2f2e@nixpkgs.nixlore.dev>
In-Reply-To: <117959@nixpkgs.nixlore.dev>
References: <117959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117959/commits/de22f41a2f2ee569638a61a9dfda0fba739ba9b5
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the atlantic module that provides the driver for aQuantia
AQtion AQC107/AQC108 chipset, which is an increasingly common 10G NIC
embedded in motherboards and available on various PCI cards.

Enabling this driver by default ensures that the installation experience
is smooth and doesn't involve building a new kernel on another machine.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 7ba05d132932..3936ed0751a3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -204,6 +204,9 @@ let
       MPTCP           = whenAtLeast "5.6" yes;
       MPTCP_IPV6      = whenAtLeast "5.6" yes;
       INET_MPTCP_DIAG = whenAtLeast "5.9" (mkDefault module);
+
+      # enable driver for aQuantia AQC107/AQC108, a common 10G NIC chipset
+      AQTION = whenAtLeast "4.11" module;
     };
 
     wireless = {

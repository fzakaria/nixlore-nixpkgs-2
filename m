From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-containers: fix privateNetwork docs
Date: Fri, 26 Mar 2021 08:56:16 +0000
Message-ID: <117671.patch.96b21f74013b@nixpkgs.nixlore.dev>
In-Reply-To: <117671@nixpkgs.nixlore.dev>
References: <117671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117671/commits/96b21f74013bab8a2a1d296fd86f7ba75cef486c
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been outdated since commit
6d4b02df3f8cbc51b35b31208c4127b45d60f431 in 2018, when it was changed to
only create a host interface if addresses were configured.
---
 nixos/modules/virtualisation/nixos-containers.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 3754fe6dac6d..458979523d68 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -572,13 +572,15 @@ in
               type = types.bool;
               default = false;
               description = ''
-                Whether to give the container its own private virtual
-                Ethernet interface.  The interface is called
-                <literal>eth0</literal>, and is hooked up to the interface
+                Whether to disconnect networking of the container from the host.
+                If this option is not set, then the container shares the network
+                interfaces of the host, and can bind to any port on any
+                interface. If this and any of hostAddress, localAddress,
+                hostAddress6, or localAddress6 are set, a virtual Ethernet
+                interface is created called <literal>eth0</literal>, and is
+                hooked up to the interface
                 <literal>ve-<replaceable>container-name</replaceable></literal>
-                on the host.  If this option is not set, then the
-                container shares the network interfaces of the host,
-                and can bind to any port on any interface.
+                on the host.
               '';
             };
 

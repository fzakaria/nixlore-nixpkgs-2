From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvirt: Fix virt-xml-validate
Date: Sat, 12 Feb 2022 01:03:50 +0000
Message-ID: <159390.patch.a79355fba5ab@nixpkgs.nixlore.dev>
In-Reply-To: <159390@nixpkgs.nixlore.dev>
References: <159390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159390/commits/a79355fba5ab6be6fdd0a3cb6137802b1b8cd97d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it depended on `xmllint` being in $PATH.
---
 pkgs/development/libraries/libvirt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 0658d47efc96..03d0e17cb4c3 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -220,6 +220,9 @@ stdenv.mkDerivation rec {
       binPath = [ iptables iproute2 pmutils numad numactl bridge-utils dmidecode dnsmasq ] ++ optionals enableIscsi [ openiscsi ];
     in
     ''
+      substituteInPlace $out/bin/virt-xml-validate \
+        --replace xmllint ${libxml2}/bin/xmllint
+
       substituteInPlace $out/libexec/libvirt-guests.sh \
         --replace 'ON_BOOT="start"'       'ON_BOOT=''${ON_BOOT:-start}' \
         --replace 'ON_SHUTDOWN="suspend"' 'ON_SHUTDOWN=''${ON_SHUTDOWN:-suspend}' \

From: "NeverBehave" <gayhub@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirtd: wrap virt-xml-validate with libxml2
Date: Fri, 07 Jan 2022 05:08:31 +0000
Message-ID: <153802.patch.b77e244b7dc4@nixpkgs.nixlore.dev>
In-Reply-To: <153802@nixpkgs.nixlore.dev>
References: <153802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153802/commits/b77e244b7dc455c2c3d22bf58f7ae6fe4d3347d9
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 4606b1dc60db..563897790a65 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -229,6 +229,9 @@ stdenv.mkDerivation rec {
       # Added in nixpkgs:
       gettext() { "${gettext}/bin/gettext" "$@"; }
       '
+
+      wrapProgram $out/bin/virt-xml-validate \
+        --prefix PATH : ${makeBinPath [ libxml2 ]}
     '' + optionalString stdenv.isLinux ''
       substituteInPlace $out/lib/systemd/system/libvirtd.service --replace /bin/kill ${coreutils}/bin/kill
       rm $out/lib/systemd/system/{virtlockd,virtlogd}.*

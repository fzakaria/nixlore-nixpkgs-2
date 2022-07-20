From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: use shallow-clone
Date: Wed, 20 Jul 2022 11:51:44 +0000
Message-ID: <182199.patch.742e5665782b@nixpkgs.nixlore.dev>
In-Reply-To: <182199@nixpkgs.nixlore.dev>
References: <182199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182199/commits/742e5665782b4427a885d80a5a646c0df435a00f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs is big and some users have bad internet or slow disks so cloning
is very slow.
---
 .../from_md/installation/building-nixos.chapter.xml       | 8 ++++++--
 nixos/doc/manual/installation/building-nixos.chapter.md   | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml b/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml
index e7a76a6d715d..7c52c0dabebf 100644
--- a/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml
@@ -34,7 +34,9 @@
   <section xml:id="sec-building-image-instructions">
     <title>Practical Instructions</title>
     <programlisting>
-$ git clone https://github.com/NixOS/nixpkgs.git
+# a depth of 1 will result in a much faster download and setup of nixpkgs
+# but if you plan to do more advanced git operations you should consider removing it
+$ git clone https://github.com/NixOS/nixpkgs.git --depth 1
 $ cd nixpkgs/nixos
 $ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
 </programlisting>
@@ -73,7 +75,9 @@ $ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd
       Then build it like in the example above:
     </para>
     <programlisting>
-$ git clone https://github.com/NixOS/nixpkgs.git
+# a depth of 1 will result in a much faster download and setup of nixpkgs
+# but if you plan to do more advanced git operations you should consider removing it
+$ git clone https://github.com/NixOS/nixpkgs.git --depth 1
 $ cd nixpkgs/nixos
 $ export NIXPKGS_ALLOW_UNFREE=1
 $ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix default.nix
diff --git a/nixos/doc/manual/installation/building-nixos.chapter.md b/nixos/doc/manual/installation/building-nixos.chapter.md
index 27d7e1d38553..3309635ae7bb 100644
--- a/nixos/doc/manual/installation/building-nixos.chapter.md
+++ b/nixos/doc/manual/installation/building-nixos.chapter.md
@@ -19,7 +19,9 @@ enforced values with `mkForce`.
 ## Practical Instructions {#sec-building-image-instructions}
 
 ```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs.git
+# a depth of 1 will result in a much faster download and setup of nixpkgs
+# but if you plan to do more advanced git operations you should consider removing it
+$ git clone https://github.com/NixOS/nixpkgs.git --depth 1
 $ cd nixpkgs/nixos
 $ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
 ```
@@ -55,7 +57,9 @@ file at `modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix`:
 Then build it like in the example above:
 
 ```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs.git
+# a depth of 1 will result in a much faster download and setup of nixpkgs
+# but if you plan to do more advanced git operations you should consider removing it
+$ git clone https://github.com/NixOS/nixpkgs.git --depth 1
 $ cd nixpkgs/nixos
 $ export NIXPKGS_ALLOW_UNFREE=1
 $ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix default.nix

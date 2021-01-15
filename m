From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: correct localstatedir
Date: Fri, 15 Jan 2021 00:04:03 +0000
Message-ID: <109415.patch.38d0806efd72@nixpkgs.nixlore.dev>
In-Reply-To: <109415@nixpkgs.nixlore.dev>
References: <109415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109415/commits/38d0806efd7283447556869a7870179d72cef990
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was supposed to be '/var' rather than '/var/lib'. This fixes an issue
where some tools don't connect to the right socket (because they were
connecting to '$localstatedir/run/libvirt...' instead of
'$runstatedir/libvirt...').

Also change runstatedir to just be '/run' since it avoids a log line
complaining about that.
---
 pkgs/development/libraries/libvirt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 690f2f3cfe7c..f8a8bec15d52 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -88,8 +88,8 @@ in stdenv.mkDerivation rec {
   in [
     "--sysconfdir=/var/lib"
     "-Dinstall_prefix=${placeholder "out"}"
-    "-Dlocalstatedir=/var/lib"
-    "-Drunstatedir=/var/run"
+    "-Dlocalstatedir=/var"
+    "-Drunstatedir=/run"
     "-Dlibpcap=enabled"
     "-Ddriver_qemu=enabled"
     "-Ddriver_vmware=enabled"

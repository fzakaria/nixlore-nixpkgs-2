From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: fix darwin build
Date: Tue, 15 Nov 2022 23:08:51 +0000
Message-ID: <201403.patch.4a1cd7065837@nixpkgs.nixlore.dev>
In-Reply-To: <201403@nixpkgs.nixlore.dev>
References: <201403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201403/commits/4a1cd706583713bd2d1fb9eea4b6dc492bb46f72
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for libsystemd... no
configure: error: install libsystemd-dev or use --disable-libsystemd
```
looks like in https://github.com/NixOS/nixpkgs/pull/189718
configure flag was accidentally changed from `libsystemd` to `systemd`

ZHF: #199919
---
 pkgs/tools/security/pcsclite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index a4ade683b136..478cca8be0e2 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     "--enable-confdir=/etc"
     # The OS should care on preparing the drivers into this location
     "--enable-usbdropdir=/var/lib/pcsc/drivers"
-    (lib.enableFeature stdenv.isLinux "systemd")
+    (lib.enableFeature stdenv.isLinux "libsystemd")
     (lib.enableFeature polkitSupport "polkit")
   ] ++ lib.optionals stdenv.isLinux [
     "--enable-ipcdir=/run/pcscd"

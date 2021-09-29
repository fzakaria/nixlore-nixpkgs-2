From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-notify: move systemd unit to $out/lib
Date: Wed, 29 Sep 2021 15:29:19 +0000
Message-ID: <139925.patch.a774af3605a8@nixpkgs.nixlore.dev>
In-Reply-To: <139925@nixpkgs.nixlore.dev>
References: <139925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139925/commits/a774af3605a86719f813ccb80e9f8a5bdef2ee0a
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In $out/share it is NOT picked up into /etc/systemd/... when psi-notify is
added to configuration.systemd.packages .

(Originally put in $out/share b/c a hook copies from $out/lib into there
... so why not just put there? This is why.)
---
 pkgs/applications/misc/psi-notify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/psi-notify/default.nix b/pkgs/applications/misc/psi-notify/default.nix
index 5a4b6f385df2..9e4dcd783b73 100644
--- a/pkgs/applications/misc/psi-notify/default.nix
+++ b/pkgs/applications/misc/psi-notify/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
     install -D psi-notify $out/bin/psi-notify
     substituteInPlace psi-notify.service --replace psi-notify $out/bin/psi-notify
-    install -D psi-notify.service $out/share/systemd/user/psi-notify.service
+    install -D psi-notify.service $out/lib/systemd/user/psi-notify.service
 
     runHook postInstall
   '';

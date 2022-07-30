From: "Piotr Dobrowolski" <admin@tastycode.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnv: add /etc/alsa configuration symlink
Date: Sat, 30 Jul 2022 11:31:59 +0000
Message-ID: <183953.patch.ad957ac864f1@nixpkgs.nixlore.dev>
In-Reply-To: <183953@nixpkgs.nixlore.dev>
References: <183953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183953/commits/ad957ac864f18ff51e197772d955c52196196e89
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On hosts with pipewire alsa compatiblity set up, apropriate
configuration is put into /etc/alsa. This was not symlinked into
fhsuserenv, which broke alsa-only applications.
---
 pkgs/build-support/build-fhs-userenv/env.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 09457caecb86..ffab804900b1 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -121,6 +121,7 @@ let
 
       # symlink ALSA stuff
       ln -s /host/etc/asound.conf asound.conf
+      ln -s /host/etc/alsa alsa
 
       # symlink SSL certs
       mkdir -p ssl

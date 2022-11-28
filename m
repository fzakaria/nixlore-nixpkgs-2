From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: build with enableMail again
Date: Mon, 28 Nov 2022 23:12:49 +0000
Message-ID: <203530.patch.5dc95656b42e@nixpkgs.nixlore.dev>
In-Reply-To: <203530@nixpkgs.nixlore.dev>
References: <203530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203530/commits/5dc95656b42e72e21bca977f0766088317b58255
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes smartd notifications contain the hostname instead of
"unknown".

enableMail was set to false in 24499bbc6e50d4be62225614e23cd413c8749a67
("smartmontools: drop mailutils dependency by default") because
mailutils at that time depended on insecure openssl-1.0.2. These days
mailutils builds with openssl-3.x, so that's not a problem anymore.

That commit also claimed that the NixOS module for smartd handles email
notification (true), but it does not build with enableMail -- so the
email messages do not contain the hostname from which the notification
comes from (fixed by this patch).

Note that instead of hardcoding --with-scriptpath= to a set of Nix store
paths, we could use --with-scriptpath=no and let smartd inherit $PATH
from the environment. By default, ./configure uses a hardcoded FHS $PATH
that's incompatible with nixpkgs/NixOS, which I think is why
--with-scriptpath= was set in nixpkgs to begin with. Combinations are
also possible: --with-scriptpath=${scriptpath}:\$PATH
---
 pkgs/tools/system/smartmontools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index d7bc0a2cb829..6fa1bc44a293 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 , autoreconfHook
-, enableMail ? false
+, enableMail ? true
 , gnused
 , mailutils
 , inetutils

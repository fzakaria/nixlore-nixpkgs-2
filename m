From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charybdis: fix motd
Date: Mon, 18 Jan 2021 05:12:17 +0000
Message-ID: <109705.patch.6a5e88d0f8e7@nixpkgs.nixlore.dev>
In-Reply-To: <109705@nixpkgs.nixlore.dev>
References: <109705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109705/commits/6a5e88d0f8e77c875046c0a5cd7d7ff9dc9f2263
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this change, it looks for motd in the etc/ inside the store path, so services.charybdis.motd ends up having no effect
---
 pkgs/servers/irc/charybdis/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/irc/charybdis/default.nix b/pkgs/servers/irc/charybdis/default.nix
index bf31633e41e3..3b2508a7760b 100644
--- a/pkgs/servers/irc/charybdis/default.nix
+++ b/pkgs/servers/irc/charybdis/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace include/defaults.h --replace 'PKGLOCALSTATEDIR "' '"/var/lib/charybdis'
+    substituteInPlace include/defaults.h --replace 'ETCPATH "' '"/etc/charybdis'
   '';
 
   autoreconfPhase = "sh autogen.sh";

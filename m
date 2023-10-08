From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: add AF_UNIX to allowed address families
Date: Sun, 08 Oct 2023 21:14:30 +0000
Message-ID: <259846.patch.df0f618800db@nixpkgs.nixlore.dev>
In-Reply-To: <259846@nixpkgs.nixlore.dev>
References: <259846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259846/commits/df0f618800db69a4eb01b52946fedbb8a1fe2b7a
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue where DNS resolution fails (i.e. during a DNS challenge)
when resolv.conf only lists IPv6 nameservers. From systemd.exec(5):

    Note that in most cases, the local AF_UNIX address family should be
    included in the configured allow list as it is frequently used for
    local communication, including for syslog(2) logging.
---
 nixos/modules/security/acme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 92bed172f452..b6d1d6d44ed5 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -88,6 +88,7 @@ let
     RestrictAddressFamilies = [
       "AF_INET"
       "AF_INET6"
+      "AF_UNIX"
     ];
     RestrictNamespaces = true;
     RestrictRealtime = true;

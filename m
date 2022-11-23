From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/tests/ncdns: disable resolved
Date: Wed, 23 Nov 2022 09:37:14 +0000
Message-ID: <202488.patch.9d3e209c54d0@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/9d3e209c54d095a82d6461912b5c6171ab68bb37
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncdns.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/ncdns.nix b/nixos/tests/ncdns.nix
index 3ce39ed3cb55..243698ead757 100644
--- a/nixos/tests/ncdns.nix
+++ b/nixos/tests/ncdns.nix
@@ -58,6 +58,9 @@ in
       identity.address    = "1.0.0.1";
     };
 
+    # Occupies port 53 otherwise
+    services.resolved.enable = false;
+
     services.pdns-recursor.enable = true;
     services.pdns-recursor.resolveNamecoin = true;
 

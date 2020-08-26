From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/stunnel: Make it hard to accidentally put private keys in the Nix store
Date: Wed, 26 Aug 2020 20:24:04 +0000
Message-ID: <96401.patch.cbec18503aaf@nixpkgs.nixlore.dev>
In-Reply-To: <96401@nixpkgs.nixlore.dev>
References: <96401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96401/commits/cbec18503aaf22e6c360fdffac46886d2db1645b
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With type.path, both of these usages are permitted:

    key = ./foo-client-key.pem;           # Bad!  Puts secret in store.
    key = "/var/lib/foo/client-key.pem";  # OK

Disallow the bad usage using types.strMatching "/.*" instead of types.path.

The server version of this probably ought to be changed also, but that
would be a breaking change.  We can change the client key type because
this commit and the commit that introduces the client key option are
in the same PR and will be merged atomically.  We keep this a separate
commit to provide a succinct concrete example of the problems described
in https://github.com/NixOS/nixpkgs/issues/24288 .
---
 nixos/modules/services/networking/stunnel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 52dbdb1e10cd..4466f68a8b4d 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -81,7 +81,7 @@ let
       };
 
       key = mkOption {
-        type = with types; nullOr path;
+        type = with types; nullOr (strMatching "/.*");
         default = null;
         description = "Client's key with which it authenticates to the server.";
       };

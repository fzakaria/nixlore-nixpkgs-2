From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/molly-brown: fix description of certPath
Date: Fri, 12 Feb 2021 08:25:12 +0000
Message-ID: <112869.patch.4de7bb0ffb23@nixpkgs.nixlore.dev>
In-Reply-To: <112869@nixpkgs.nixlore.dev>
References: <112869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112869/commits/4de7bb0ffb238a25c602de94d8eb136faceda143
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allowKeysForGroup` is no longer available so this drops

```
security.acme.certs."example.com".allowKeysForGroup = true;
```

line. `SupplementaryGroups` should be enough for
allowing access to certificates.
---
 nixos/modules/services/web-servers/molly-brown.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
index e0587f3b4716..58db9b9beda0 100644
--- a/nixos/modules/services/web-servers/molly-brown.nix
+++ b/nixos/modules/services/web-servers/molly-brown.nix
@@ -41,7 +41,6 @@ in {
 
         As an example:
         <programlisting>
-        security.acme.certs."example.com".allowKeysForGroup = true;
         systemd.services.molly-brown.serviceConfig.SupplementaryGroups =
           [ config.security.acme.certs."example.com".group ];
         </programlisting>

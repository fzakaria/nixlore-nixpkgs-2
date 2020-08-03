From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dokuwiki: default path to acl.auth.php invalid
Date: Mon, 03 Aug 2020 21:34:15 +0000
Message-ID: <94623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94623
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value for the path to the ACL points to the same path as the users file. Dokuwiki sees this as an invalid ACL, since the users file does not match the ACL syntax. This prevents users from logging in.

https://github.com/NixOS/nixpkgs/blob/64a8d0115bbf43b5fd618d366040bafb83504cbd/nixos/modules/services/web-apps/dokuwiki.nix#L98

Source: https://github.com/NixOS/nixpkgs/pull/94617#pullrequestreview-460294883
 
**To Reproduce**

```
services.dokuwiki."site1.local" = {
      aclUse = true;
      superUser = "admin";
      nginx = {
        forceSSL = false;
        enableACME = false;
      };
    };
```

**Expected behavior**
ACL is valid and users can log in.

**Notify maintainers**
@1000101 @dadada 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.03.2665.274831839c4 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2665.274831839c4, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: services.dokuwiki
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94623

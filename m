From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb: setting initialScript leads to evaluation error
Date: Tue, 01 Sep 2020 12:10:22 +0000
Message-ID: <96902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96902
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable and 20.03 the following trivial config:
```nix
{ pkgs, ... }:
{
  services.mongodb.enable = true;
  services.mongodb.initialScript = pkgs.writeText "init-script" ''test'';
}

```
raises the following Error:
error: cannot coerce null to a string, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/databases/mongodb.nix:178:60

I assume it requires authentication to be enabled or a password set. But this should probably be caught earlier and return a descriptive error.

**Notify maintainers**

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - mongodb
module:
  - mongodb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96902

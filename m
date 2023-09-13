From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd services should allow wildcards in some attributes like `requiredBy`
Date: Wed, 13 Sep 2023 12:46:46 +0000
Message-ID: <254946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254946
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular expression that validates some attributes for system services in the nixos module is too restrictive. For example this snippet of a service definition:

```nix
{
  systemd.services.generate-acme-secret = {
    requiredBy = [ "acme-*.service" ];
    before = [ "acme-*.service" ];
    # ...
  };
  # ...
}
```
would be valid, were it not for:
```
error: A definition for option `systemd.services.generate-acme-secret.before."[definition 1-entry 1]"' is not of type `string matching the pattern [a-zA-Z0-9@%:_.\-]+[.](service|socket|device|mount|automount|swap|target|path|timer|scope|slice)'. Definition values:
       - In `/nix/store/6pldlypc20h6lkv4z1srl7wjjyx3km8p-source/machines/acme.nix': "acme-*.example.com.service"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254946

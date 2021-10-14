From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MongoDB service fails when changing port
Date: Thu, 14 Oct 2021 22:45:13 +0000
Message-ID: <141678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141678
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Changing the MongoDB port causes the service to fail

When changing the MongoDB port in the `extraConfig` option the MongoDB service fails because when the service calls `mongo` it doesn't specify not to use the default port. The best way to fix this would probably make the `net.port` option in the MongoDB configuration a Nix option so can call mongo with `mongo --port ${cfg.port}`.

The relevant lines:
- https://github.com/NixOS/nixpkgs/blob/2a6b94d940bac9a56306f10242a348264ab91c90/nixos/modules/services/databases/mongodb.nix#L165
- https://github.com/NixOS/nixpkgs/blob/2a6b94d940bac9a56306f10242a348264ab91c90/nixos/modules/services/databases/mongodb.nix#L167
- https://github.com/NixOS/nixpkgs/blob/2a6b94d940bac9a56306f10242a348264ab91c90/nixos/modules/services/databases/mongodb.nix#L188

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the `extraConfig` option to:
```yaml
net.port = XXXX # any non-default port
```
2. Set `enableAuth` to true or create an `initialScript` to force a call to `mongo`
3. Attempt to run the MongoDB service.

### Expected behavior

MongoDB service should start as expected with initial script.

### Notify maintainers

No real maintainer. I can contribute a fix but might take a little time as I have never contributed before.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `0`
 - host os: `Linux 5.12.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: services.mongodb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141678

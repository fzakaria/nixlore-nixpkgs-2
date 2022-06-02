From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos/netbox] Config referenced in config attribute
Date: Thu, 02 Jun 2022 09:45:40 +0000
Message-ID: <175912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175912
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The netbox module references `config.services.redis.servers.netbox.user` inside the attribute name.

https://github.com/NixOS/nixpkgs/blob/7c64469d8fa13cd9655a3044750fc379abea3c3c/nixos/modules/services/web-apps/netbox.nix#L263

That unnecessarily forces `config.services.redis.servers.netbox.user` even when services.netbox.enable is false. This breaks building our nixos builds because we have our own redis module (that lacks the above option), despite netbox being disabled.

### Steps To Reproduce

Build some (empty) nixos module with `disabledModules = [ "services/databases/redis.nix" ];` and watch it blow up:
```
error: The option `services.redis.servers' does not exist. Definition values:
       - In `/nix/store/88mwr055cc6jmidr495ghzcbdr3y2jyq-nixpkgs-src/nixos/modules/services/web-apps/netbox.nix':
           {
             _type = "if";
             condition = false;
             content = {
               netbox = {
           ...

```

### Notify maintainers
@n0emis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175912

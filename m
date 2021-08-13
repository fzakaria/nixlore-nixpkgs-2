From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.formats.yaml does not generate the well known YAML although JSON is a subset of YAML
Date: Fri, 13 Aug 2021 18:34:54 +0000
Message-ID: <133802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133802
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.formats.yaml` is using the same generation function as the JSON one

I am without time to focus on this but I want to let you know about.

### Steps To Reproduce
```nix
# on nix repl assuming pkgs as import <nixpkgs> {}

yaml = pkgs.formats.yaml {}
:b yaml.generate "test.yaml" {test = 2;}
```
### Expected behavior
It will derivate a JSON file instead of a YAML one

The test is also broken: https://github.com/NixOS/nixpkgs/blob/9bd0578528cb8873732d1400133e120ed6ede73f/pkgs/pkgs-lib/tests/formats.nix

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@acer-nix ~ 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.20210710.cf59fbd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/yh05k932arpkhblqrxnjcp28fpqh7nia-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  formats.yaml
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133802

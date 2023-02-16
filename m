From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-compose_1 - (python import) no module named 'compose'
Date: Thu, 16 Feb 2023 18:20:12 +0000
Message-ID: <216671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216671
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With docker-compose v1, it's expected that you will have a python module available for import.  This is reproducible by installing docker-compose with pip on other distributions.  If memory serves, distribution packages for v1 would also provide the compose module to python in addition to the binary.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```yml
          environment.systemPackages = with pkgs; [
            (python3.withPackages (ps: with ps; [
              docker
              pkgs.docker-compose_1
            ]))
          ];
```
2.
```console
nixos-rebuild switch
```
3.
```console
$ python
>>> import compose

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'compose'
```
### Expected behavior
compose module is imported successfully.

### Notify maintainers

@Frostman

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.20230209.49efda9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216671

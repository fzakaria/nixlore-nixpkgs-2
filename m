From: "erahhal" <erahhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install `docker-compose` python package into `site-packages`
Date: Tue, 08 Mar 2022 05:33:42 +0000
Message-ID: <163263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163263
X-GitHub-Login: erahhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`docker-compose` python packages is not installed as part of `site-packages`

### Steps To Reproduce
1. Add the following to config:
```
environment.systemPackages = [
  (let
    my-python3-packages = python3-packages: with python3-packages; [
      docker
      docker-compose
      pyyaml
      requests
    ];
    python3-with-my-packages = python3.withPackages my-python3-packages;
  in
  python3-with-my-packages)
];
```
2. Note that all packages except `docker-compose` are in `site-packages`
3. Note that python scripts can import all modules except `compose`

### Expected behavior
`docker-compose`'s `compose` module should be in `site-packages`

### Metadata

```console
 - system: `"x86_64-linux"` 
 - host os: `Linux 5.15.24, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes` 
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1` 
 - nixpkgs: `/nix/store/d9wpzgyjlpw1424kw2lyilah6690fnk3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163263

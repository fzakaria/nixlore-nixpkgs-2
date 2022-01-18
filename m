From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prowlarr: not working correctly without user
Date: Tue, 18 Jan 2022 13:43:52 +0000
Message-ID: <155475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155475
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when using:
```
services.prowlarr.enable = true;
```
the resulting service is having multiple errors and does not work like intended:
```
2022-01-18 14:21:35.8|Fatal|ProwlarrErrorPipeline|Request Failed. GET /api/v1/update

[v0.1.8.1231] System.Net.WebException: The SSL connection could not be established, see inner exception.: 'https://prowlarr.servarr.com/v1/update/develop/changes?version=0.1.8.1231&os=linux&arch=Arm64&runtime=netc
ore&runtimeVer=6.0.0&prevVersion=0.1.2.1060&active=false'
 ---> System.Net.WebException: The SSL connection could not be established, see inner exception.
 ---> System.Net.Http.HttpRequestException: The SSL connection could not be established, see inner exception.
 ---> System.InvalidOperationException: The home directory of the current user could not be determined.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.prowlarr.enable = true;`

### Expected behavior
No errors and the applications works

### Possible ugly fix:
adding:
```
users.users.prowlarr = {
  isSystemUser = true;
  home = "/var/lib/prowlarr";
  group = "prowlarr";
  uid = 61654;
};
users.groups.prowlarr.gid = 61654;
```
### Notify maintainers

@jdreaver

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/vs01795cwqz8mf3fxvhh85dhwh3w9h6d-bash-interactive-5.1-p8-dev
copying path '/nix/store/vs01795cwqz8mf3fxvhh85dhwh3w9h6d-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335288.3ddd960a3b5, nixos-unstable-22.05pre343321.78cd22c1b86"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155475

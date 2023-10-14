From: "Nebdir" <Nebdir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-nix does not properly resolve anything if a source with credentials is present
Date: Sat, 14 Oct 2023 12:32:22 +0000
Message-ID: <261051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261051
X-GitHub-Login: Nebdir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the generation completely stops, the result is an empty file

### Steps To Reproduce
Steps to reproduce the behavior:
1. add a nuget source with an username and password
2. run `dotnet restore -p packages`
3. run `nuget-to-nix packages > deps.nix`

### Expected behavior
a valid generated `desp.nix` file

### Notify maintainers
@IvarWithoutBones

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
**Caution, im running everything here inside a nix docker container**
found in the same session as #261049 
```console
bash-5.1# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.6-200.fc.x86_64`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261051

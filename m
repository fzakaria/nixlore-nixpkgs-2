From: "Nebdir" <Nebdir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-nix failes to resolve packages properly
Date: Sat, 14 Oct 2023 12:27:27 +0000
Message-ID: <261049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261049
X-GitHub-Login: Nebdir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
using a nuget.config file containing an additional package source results in a missing backslash (/) between package url and package path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add a nuget.config file with an additional source
2. run `dotnet restore -p packages`
3. run `nuget-to-nix packages > deps.nix`

### Expected behavior
a valid url in the generated `desp.nix` file

### Notify maintainers
@IvarWithoutBones

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
**Caution, im running everything here inside a nix docker container**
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
GitHub: https://github.com/NixOS/nixpkgs/issues/261049

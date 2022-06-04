From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-web does not build on master
Date: Sat, 04 Jun 2022 20:31:36 +0000
Message-ID: <176288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176288
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix-build -A jellyfin` at commit 0fe729dfae92b676a99067312e1637b3527cb75d

### Build log

```text
these 2 derivations will be built:
  /nix/store/0r26521cd4ihaw9ia1q320819i7rzkya-jellyfin-web-10.7.7.drv
  /nix/store/k1lv8acvrbaqmms5dx7ihqw8nay95sv8-jellyfin-10.7.7.drv
building '/nix/store/0r26521cd4ihaw9ia1q320819i7rzkya-jellyfin-web-10.7.7.drv'...
unpacking sources
unpacking source archive /nix/store/4n28kmji75gd671zm8v6xg8ywghv3s2s-source
source root is source
patching sources
configuring
no configure script, doing nothing
building

error: builder for '/nix/store/0r26521cd4ihaw9ia1q320819i7rzkya-jellyfin-web-10.7.7.drv' failed with exit code 243;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/4n28kmji75gd671zm8v6xg8ywghv3s2s-source
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       >
       For full logs, run 'nix log /nix/store/0r26521cd4ihaw9ia1q320819i7rzkya-jellyfin-web-10.7.7.drv'.
error: 1 dependencies of derivation '/nix/store/k1lv8acvrbaqmms5dx7ihqw8nay95sv8-jellyfin-10.7.7.drv' failed to build
```

### Additional context

Same root cause as #176127, see that issue for more details.

As a workaround change this line:

https://github.com/NixOS/nixpkgs/blob/0fe729dfae92b676a99067312e1637b3527cb75d/pkgs/servers/jellyfin/web.nix#L59

to `HOME="$(mktemp -d)" npm run build:production`

This seems to be impacting a few packages.  I am not sure if I should open a pull-request with my workaround, or wait for a fix for npm.

### Notify maintainers

@nyanloutre  @minijackson @purcell @jojosch 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(alex): `""`
 - channels(root): `"nixos-21.11, nixos-unstable, nixos-unstable-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176288

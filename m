From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spdlog fails to build on nixos with latest unstable and master
Date: Tue, 25 Jul 2023 08:00:07 +0000
Message-ID: <245336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245336
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Spdlog package is called with wrong parameters in some point of nixpkgs. It expects `fmt_9` but gets `fmt`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/pimeys/nixos`
2. `nix flake update`
3. `nixos-rebuild --flake '.#purrpurr' build`

### Expected behavior
The flake builds successfully.

### Screenshots
Instead we get an error:

```console
❯ nixos-rebuild --flake '.#purrpurr' build
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'head' builtin

         at /nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source/lib/modules.nix:768:9:

          767|     in warnDeprecation opt //
          768|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          769|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'fmt'

       at /nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source/pkgs/development/libraries/spdlog/default.nix:1:1:

            1| { lib
             | ^
            2| , stdenv
       Did you mean fmt_9?
```

### Additional context
Works well if I don't update the flakes, so this error happened in the past week or so.

### Notify maintainers

Pinging @doronbehar due to you updating something similar to the package the last time, and @obadz who's the maintainer of the package.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/skjaxjyjqf933mw7pcnhxzms9hk593q9-nix-info
copying path '/nix/store/skjaxjyjqf933mw7pcnhxzms9hk593q9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230715.8acef30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(pimeys): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245336

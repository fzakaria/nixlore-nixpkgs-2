From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LuaRocks does not respect $XDG_CONFIG_HOME
Date: Fri, 13 Oct 2023 22:02:21 +0000
Message-ID: <260951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260951
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The default LuaRocks configuration generated at `$out/etc/luarocks/config-<version>.lua` hardcodes one of the `rocks _trees` as `$HOME/.luarocks`. LuaRocks by default [explicitly respects the XDG_CONFIG_HOME environment variable](https://github.com/luarocks/luarocks/wiki/Config-file-format) and so this behaviour provides a slightly degraded user experience.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install LuaRocks as a lua Package (`lua5_3.withPackages(ps: [ ps.luarocks ])`)

### Expected behavior
LuaRocks to default to generating user/local configuration in `$XDG_CONFIG_HOME/luarocks/`.

### Notify maintainers

@7c6f434c  @teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[23:10:35] dch@cognac /home/dch [SIGINT] 
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20231011.bd1cde4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(dch): `"unstable"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260951

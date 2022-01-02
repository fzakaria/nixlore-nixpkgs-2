From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: Allow raw JSON configs
Date: Sun, 02 Jan 2022 00:50:40 +0000
Message-ID: <153142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153142
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current `services.caddy` definition does not allow one to provide a `configFile` in simple JSON, Caddy V2's native config format, because `adapter` is required. "json5" or "jsonc" adapters currently don't work in stable (probably missing plugins), but an adapter shouldn't be necessary.

One way forward would be to simply omit the `--adapter` argument if `cfg.adapter` is set to the empty string.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to specify a JSON file as `services.caddy.configFile`.

### Expected behavior
It should be possible to specify raw JSON, natively processed by Caddy, as the configFile.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Br1ght0ne

### Metadata

(N.B. this is still a problem in master, and my patch is against master)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334139.1bd4bbd49be"`
 - channels(dwf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153142

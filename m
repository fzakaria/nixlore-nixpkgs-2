From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails due to wg-quick
Date: Tue, 25 Apr 2023 01:35:11 +0000
Message-ID: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a machine using `wg-quick` via the `configFile` option with nothing particularly special in the config file. When I `nixops deploy` or `nixos-rebuild switch` it fails due to the interface already existing:

```
× wg-quick-wg0.service - wg-quick WireGuard Tunnel - wg0
     Loaded: loaded (/etc/systemd/system/wg-quick-wg0.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Mon 2023-04-24 19:21:20 MDT; 337ms ago
   Duration: 1w 4d 7h 46min 7.162s
    Process: 660632 ExecStart=/nix/store/9ll9s1cyi0bjb556nkiav2y9bjk1anyn-unit-script-wg-quick-wg0-start/bin/wg-quick-wg0-start (code=exited, status=1/FAILURE)
   Main PID: 660632 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 46ms

Apr 24 19:21:20 r systemd[1]: Starting wg-quick WireGuard Tunnel - wg0...
Apr 24 19:21:20 r wg-quick-wg0-start[660639]: .wg-quick-wrapped: `wg0' already exists
Apr 24 19:21:20 r systemd[1]: wg-quick-wg0.service: Main process exited, code=exited, status=1/FAILURE
Apr 24 19:21:20 r systemd[1]: wg-quick-wg0.service: Failed with result 'exit-code'.
Apr 24 19:21:20 r systemd[1]: Failed to start wg-quick WireGuard Tunnel - wg0.
warning: error(s) occurred while switching to the new configuration
```

If I `ip link del wg0` first, the nixos-rebuild succeeds.

### Steps To Reproduce

As per above.

### Expected behavior

I'm able to `nixos-rebuild switch` without error. 

### Additional context

I suspect that a `postStop` `ip link del` [as in the wireguard config](https://github.com/NixOS/nixpkgs/blob/c251c021fe168479f811d1496d5c4571592d8dfa/nixos/modules/services/networking/wireguard.nix#L482) would resolve this issue. I'd be happy to make a PR to this effect.

### Notify maintainers

@cab404 @ncfavier 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.20230424.f536431`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - channels(n8henrie): `"nixpkgs-22.11"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228055

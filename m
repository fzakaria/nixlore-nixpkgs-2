From: "garaiza-93" <garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Thu, 13 Apr 2023 22:00:37 +0000
Message-ID: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to logs, the `xxd` dependency is missing.
Additionally, write protections on files within `lang/` can make steamtinkerlaunch look "stuck" when really `rm` is waiting for user input.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In terminal, execute `steamtinkerlaunch compat add` to add it as a compatability tool.
2. Execute `steam` in a terminal.
3. Set a game to use `steamtinkerlaunch` in the game's Properties.
4. Start the game; note steam's output to the terminal.
5. Note the following lines:
`rm: remove write-protected regular file '/home/user/.config/steamtinkerlaunch/lang/english.txt'?`
```
Thu Apr 13 04:55:39 PM CDT 2023 ERROR - checkIntDeps - xxd not found!
Thu Apr 13 04:55:39 PM CDT 2023 ERROR - checkIntDeps - Above programs need to be installed to use 'steamtinkerlaunch'
Thu Apr 13 04:55:39 PM CDT 2023 ERROR - checkIntDeps The dependency check can be disabled by enabling 'SKIPINTDEPCHECK' - exiting now
```

### Expected behavior
- No prompts for removing a write protected file (should it even be write-protected?)
- `xxd` dependency included OOTB.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I tested this on Fallout: New Vegas, and Skyrim Special Edition.

### Notify maintainers
@urandom2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22, NixOS, 23.05 (Stoat), 23.05.20230403.53dad94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226086

From: "jowj" <jowj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Espanso package doesn't include all dependencies
Date: Tue, 21 Mar 2023 17:45:23 +0000
Message-ID: <222398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222398
X-GitHub-Login: jowj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Espanso package doesn't include all dependencies. You can build it, but when you try to run it as a service you get the following errors:

Mar 21 12:36:52  .espanso-wrapped[3768308]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
Mar 21 12:36:52  .espanso-wrapped[3768308]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
Mar 21 12:36:52  .espanso-wrapped[3768308]: Pre-check was not successful, espanso could not be started.
Mar 21 12:36:52  systemd[2966]: espanso.service: Main process exited, code=exited, status=5/NOTINSTALLED

I am able to replicate this on latest stable and unstable nixpkgs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On nixos, install espanso by editing your `configuration.nix` file.
2. Run `nixos-rebuild --switch`
3. Register espanso as a service by running `espanso register`
4. Reload user daemon by running `systemctl --user daemon-reload`
5. Attempt to start the service `systemctl --user start espanso.service`
6. Check errors with `journalctl -xe`.

### Expected behavior
The espanso service should start and run without exiting immediately and failing.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@kimat, tagging you since you're listed as a maintainer here.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
12:44:29 ǰ ☭ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.3253.eac7da7b519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(josiah): `"nixos-21.11.337975.eabc3821918"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Please let me know if I can provide anything else.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222398

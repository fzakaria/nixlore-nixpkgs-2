From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Tue, 03 Oct 2023 16:55:22 +0000
Message-ID: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Between commits e35dcc04a3853da485a396bdd332217d0ac9054f - 8a86b98f0ba1c405358f1b71ff8b5e1d317f5db2 a change has been included which causes all SSL BINDs inside OpenLDAP to fail. Reverting fixes the issue.

Error message is specifically `err=49 (invalidCredentials)`.

Of note is that the package version of OpenLDAP has not changed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a OpenLDAP server with `ldaps://` support. (complicated!)
2. Run any BINDs against it, for example with `ldapsearch`.
3. See the error given be `err=49`.

### Expected behavior
Authentication functions as before.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dasj @hexa @ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

(command ran after revert, so this may be incorrect)
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.xxxxxxx`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258833

From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dendrite: signing key can only be accessed by root
Date: Wed, 18 May 2022 16:22:04 +0000
Message-ID: <173509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173509
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Dendrite service seems to move /var/lib/dendrite/matrix_key.pem inside /var/lib/private (mode 700 own by root) and symlink it back, and thus mess with the permission an operator could have intended to give the key.  Personally I created the key with the dendrite user which is also given access with the PostgreSQL database to run the service and expect that user can read the key.

This affects manual [account creation via `create-account`](https://matrix-org.github.io/dendrite/administration/createusers#from-the-command-line), which requires permission to both the database and the key.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create the key using user dendrite:

       sudo -u dendrite mkdir -p /var/lib/dendrite
       nix-shell -p dendrite --run 'sudo -u dendrite generate-keys --private-key /var/lib/dendrite/matrix_key.pem'

2. Enable dendrite service
3. In a directory readable by dendrite (e.g. /tmp), since the command tries to look up relative path:

       nix-shell -p dendrite --run 'sudo -u dendrite create-account -config /run/dendrite/dendrite.yaml -username foo -password bar'

### Expected behavior
Account created successfully.

### Notify maintainers
@mjlbach because of https://github.com/NixOS/nixpkgs/commit/ff43bbe53e370fa1072e952b89d0a32fb1dfda3a#diff-80755fce7bad4cc6213e6e0bdf661ebe8b3c5347cd4ebd2e636bfe1c04253a4cR155

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 5.10.98.23-livepatched, NixOS, 22.05 (Quokka), 22.05pre377574.fb222e00868`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.0`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173509

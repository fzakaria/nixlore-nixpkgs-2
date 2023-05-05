From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not specifying ACME e-mail address produces vague error
Date: Fri, 05 May 2023 18:05:45 +0000
Message-ID: <230161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230161
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If not specifying an e-mail address for ACME (through `security.acme.defaults.email` or otherwise), a vague error is produced:

```
error: cannot coerce null to a string

       at /nix/store/ihc3w1d56y04f5n5aszzmcw4vfd68sx0-nh117is9llirai9ynibnxvq23nmdvp4d-source/nixos/modules/security/acme/default.nix:381:166:

          380|         # We also need an account key. Avoids #190493
          381|         if cmp -s domainhash.txt certificates/domainhash.txt && [ -e 'certificates/${keyName}.key' -a -e 'certificates/${keyName}.crt' -a -n "$(find accounts -name '${data.email}.key')" ]; then
             |                                                                                                                                                                      ^
          382|
(use '--show-trace' to show detailed location information)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `security.acme.acceptTerms` but do *not* specify an e-mail address
2. Enable `enableACME` within an nginx virtual host
3. Evaluate

### Expected behavior
A clear error should be produced, explaining that an e-mail address is required; for example suggesting setting `security.acme.defaults.email` (like the documentation does).

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@m1cr0man 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.4037.cc45a3f8c98`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sven): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

(Note that `morph` is being used, pointed at the latest `22.11` channel)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230161

From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snowsql fails with missing libcrypto library
Date: Sat, 05 Nov 2022 02:38:21 +0000
Message-ID: <199622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199622
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`snowsql` fails with an error that a dependency is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. allow unfree packages: `export NIXPKGS_ALLOW_UNFREE=1`
2. run: `nix run nixpkgs#snowsql --impure -- --accountname unknown --username alice <<<"select current_user()"`
3. supply any text when prompted to enter a password

### Expected behavior
The command should either succeed when supplied with valid parameters or end with an error message to the effect that the parameters aren't valid.

### Screenshots
The following error is not one of the expected error:
```
The library libcrypto could not be found
If the error message is unclear, enable logging using -o log_level=DEBUG and see the log to find out the cause. Contact support for further help.
```
### Additional context
`snowsql` runs without the above error when `binutils` is also installed.

`snowsql` is likely written in Python using `snowflake-connector-python` which had a known bug as described in [#176917 ](https://github.com/NixOS/nixpkgs/issues/176917).

Additional reference: https://github.com/dbt-labs/dbt-core/issues/3366#issuecomment-849764321

### Notify maintainers

@andehen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3, NixOS, 22.11 (Raccoon), 22.11.20221025.f994293`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(padhia): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199622

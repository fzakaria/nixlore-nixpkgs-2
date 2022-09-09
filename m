From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.acme.certs fails to renew certs if email has changed.
Date: Fri, 09 Sep 2022 12:42:53 +0000
Message-ID: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When the ACME email address has changed renewal fails with error "Account me@example is not registered. Use 'run' to register a new account.".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup `security.acme.certs` to issue a certificate.
2. Change `security.acme.certs.<name>.email` to something else.
3. Wait for renewal to run.

### Expected behavior

The module re-registers and issues a certificate.

### Screenshots
```
2022/09/09 09:35:54 Account kevin@example is not registered. Use 'run' to register a new account.
```
### Additional context

It appears that this situation should be detected and a "fresh" run should be performed. (Or maybe we should ask upstream to allow renew to re-register.

### Notify maintainers

@aanderse @andrew-d @arianvp @emily @flokli @m1cr0man

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.5, NixOS, 22.11 (Raccoon), 22.11pre405560.2da64a81275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(kevincox): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190493

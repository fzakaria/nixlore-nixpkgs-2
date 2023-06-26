From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: `forceSSL` breaks `enableACME`
Date: Mon, 26 Jun 2023 19:32:38 +0000
Message-ID: <239987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239987
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am experiencing that when these two options are enabled at the same time, the certificate fails to be generated as when Let's encrypt tries to request the authorization token, it gets a "connection refused" from the machine. This does not happen when `forceSSL` is not enabled.

Once the ceritificate is generated properly without `forceSSL`, then one can enable the option and successive deployments do work.

### Steps To Reproduce
Enable both `forceSSL` end `enableACME` on a new `virtualHost` in an `nginix` configuration.

### Expected behavior
The new configuration is applied without errors.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-21.11, nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239987

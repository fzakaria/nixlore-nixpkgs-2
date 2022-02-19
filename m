From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PR #157519 breaks filebeat service
Date: Sat, 19 Feb 2022 10:15:56 +0000
Message-ID: <160869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160869
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With PR #157519 merged, the filebeat service will not start. Specifically, it fails in the `genJqSecretsReplacementSnippet` part of the `ExecStartPre` script, on the `shopt -p inherit_errexit` command, which returns error code 1.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a recent nixpkgs commit with that PR merged;
2. Set `services.filebeat.enable = true`;
3. Apply the config, and the filebeat service will not start.

### Expected behavior
The filebeat service should start normally.

### Screenshots

### Additional context

### Notify maintainers

@talyz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160869

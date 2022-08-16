From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trivy: Missing dependencies
Date: Tue, 16 Aug 2022 13:04:05 +0000
Message-ID: <186952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186952
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trivy seems to rely on tooling in the global environment

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p trivy`
2. `trivy image alpine:3.9`

### Expected behavior
Trivy should download the latest DB and scan the image

### Additional context
```
[nix-shell:~]$ trivy image alpine:3.9
2022-08-16T09:00:43.044-0400	INFO	Need to update DB
2022-08-16T09:00:43.044-0400	INFO	DB Repository: ghcr.io/aquasecurity/trivy-db
2022-08-16T09:00:43.044-0400	INFO	Downloading DB...
2022-08-16T09:00:43.044-0400	FATAL	init error: DB error: failed to download vulnerability DB: OCI artifact error: OCI artifact error: OCI repository error: error getting credentials - err: exec: "docker-credential-desktop": executable file not found in $PATH, out: ``
```

### Notify maintainers
@06kellyjac

### Metadata

```console
λ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(nequi): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/nequi/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186952

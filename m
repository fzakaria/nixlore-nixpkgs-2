From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: golangci-lint shells out to go
Date: Wed, 23 Nov 2022 21:07:14 +0000
Message-ID: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
while `golangci-lint` correctly builds, it shells out to the `go` executable, as such 

### Steps To Reproduce
steps to reproduce the behavior:
1. ensure `pkgs.go` is not installed on your system
2. `nix run nixpkgs#golangci-lint`
```
WARN Failed to discover go env: failed to run 'go env': exec: "go": executable file not found in $PATH
ERRO Running error: context loading failed: failed to load packages: failed to load with go/packages: err: go resolves to executable in current directory (./go): stderr:
```

### Expected behavior
it just works:
```
```

### Additional context
the repo does shell out to other binaries, but not as part of the `golangci-lint` binary, so those can likely be ignored

### Notify maintainers
@anpryl @manveru @mic92

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lxfwcg0km6p3rrr307i9k6pgnc4brmzb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202592

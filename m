From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: support Go workspaces (or introduce buildGoWorkspace?)
Date: Sat, 26 Nov 2022 11:49:47 +0000
Message-ID: <203039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203039
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
while attempting to package [atlas](https://github.com/ariga/atlas) for #197774, it became apparent that `buildGoModule` is not capable of handling the new [go module workspace mode](https://go.dev/ref/mod#workspaces).

technically the versions of go we have supports it, but because workspaces contradict `-mod=vendor`, see golang/go#54130, we may need to add `buildGoWorkspace`?

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a repo with `go.mod` and `go.work`
2. use `buildGoModule`
```
go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
	Remove the -mod flag to use the default readonly value,
	or set GOWORK=off to disable workspace mode.
```

### Expected behavior
derivation builds correctly

### Additional context
since we are using `GOPROXY=file://` to inject dependencies, we should not need to use -mod=vendor.

### Notify maintainers
@c00w @kalbasit @mic92 @zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11.20221121.af50806`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(Colin Arnott): `"nixos-22.05-22.05"`
 - channels(colin): `""`
 - nixpkgs: `/nix/store/lwnrrndriqm2d588lgd6184bcawj3b0z-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203039

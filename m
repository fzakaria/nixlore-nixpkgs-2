From: "arriven" <arriven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: golangci-lint not working with go1.18
Date: Thu, 31 Mar 2022 20:12:38 +0000
Message-ID: <166700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166700
X-GitHub-Login: arriven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable package override for go to go_1_18 `nixpkgs.config.packageOverrides = pkgs:{ go = pkgs.go_1_18; };`
2. Add golangci-lint to `environment.systemPackages`
3. rebuild nix with `nixos-rebuild test`
4. run `golangci-lint` and get the following error
```console
golangci-lint
panic: load embedded ruleguard rules: rules/rules.go:13: can't load fmt

goroutine 1 [running]:
github.com/go-critic/go-critic/checkers.init.22()
	github.com/go-critic/go-critic@v0.6.2/checkers/embedded_rules.go:46 +0x4b4
```

### Expected behavior
working program

### Additional context
Apparently this is a bug in golangci-lint when you try to run the executable built with go1.17 while using go1.18 - see [link](https://github.com/golangci/golangci-lint/issues/2649)
What bugs me is that [nix derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/golangci-lint/default.nix) for golangci-lint uses `buildGoModule` which should be using `pkgs.go` which points to `go_1_18` in my case but it doesn't seem to do so. Am I doing something wrong and is there a way to work around this that doesn't require setting up act or docker to lint my workspace?

### Notify maintainers
@anpryl
@manveru 
@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 22.05 (Quokka), 22.05pre365448.1063244793d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166700

From: "Habbie" <Habbie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p go sets GOPATH to readonly dir
Date: Thu, 11 Jun 2020 10:51:21 +0000
Message-ID: <90136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90136
X-GitHub-Login: Habbie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



**Describe the bug**
Inside `nix-shell -p go`, I see `GOPATH=/nix/store/1r61f7iwqfb6dm1krqpj9cjfifjnfmjx-go-1.14.2/share/go` in the environment. Then when I try to use `go mod` to grab some dependencies, I get Permission denied because that path is not writable. Unsetting GOPATH makes things work again.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p go
2. try to use `go mod` (in my case, I ran `test.sh` from https://github.com/PowerDNS/go-dnsdist-client)

**Expected behavior**
Go manages to download and use dependencies.

**Screenshots**
`go: writing go.mod cache: mkdir /nix/store/1r61f7iwqfb6dm1krqpj9cjfifjnfmjx-go-1.14.2/share/go/pkg/mod: permission denied`

**Additional context**
go says `warning: GOPATH set to GOROOT (/nix/store/1r61f7iwqfb6dm1krqpj9cjfifjnfmjx-go-1.14.2/share/go) has no effect` which evidently is a lie, as unsetting `GOPATH` makes a difference

**Notify maintainers**
cc @adisbladis (requested via IRC)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.0-0.bpo.2-amd64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(peter): `"nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/home/peter/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90136

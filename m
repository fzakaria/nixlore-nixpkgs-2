From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.18
Date: Thu, 12 May 2022 02:58:36 +0000
Message-ID: <164320.c1124478370@nixpkgs.nixlore.dev>
In-Reply-To: <164320@nixpkgs.nixlore.dev>
References: <164320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164320#issuecomment-1124478370
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the recent actions of another committer I don't really have much motivation to continue working on `go` / `buildGo*`.

___

To finish this PR:

1. check all `vendorSha256` hashes treewide and fix any that are broken (example below)
2. fix or pin packages that fail to build
  - plenty of packages will have new breakage on `x86_64-darwin` due to the outdated (10.12) SDK, really need to go through them and mark as broken to avoid people wasting time filing issues or trying to fix them (they may not realise what the root cause is and that it currently can't be fixed).
3. fix or pin packages with failing `nixosTests`

```console
❯ nix-build -A cni-plugin-flannel.go-modules --check
unpacking sources
unpacking source archive /nix/store/5palv2cyrzjx6mgxhaf4ajphr1v2l1vj-source
source root is source
patching sources
configuring
building
go: github.com/containernetworking/cni@v1.0.0: missing go.sum entry; to add it:
        go mod download github.com/containernetworking/cni
go: downloading github.com/containernetworking/cni v1.0.0
go: downloading github.com/containernetworking/plugins v1.0.0
go: downloading github.com/onsi/ginkgo v1.16.4
go: github.com/containernetworking/cni@v1.0.0: missing go.sum entry; to add it:
        go mod download github.com/containernetworking/cni
error: builder for '/nix/store/lxx49mf12pmnaa5hpkyi9ddfn3a8zhx7-cni-plugin-flannel-1.0.0-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > configuring
       > building
       > go: github.com/containernetworking/cni@v1.0.0: missing go.sum entry; to add it:
       >  go mod download github.com/containernetworking/cni
       > go: downloading github.com/containernetworking/cni v1.0.0
       > go: downloading github.com/containernetworking/plugins v1.0.0
       > go: downloading github.com/onsi/ginkgo v1.16.4
       > go: github.com/containernetworking/cni@v1.0.0: missing go.sum entry; to add it:
       >  go mod download github.com/containernetworking/cni
       For full logs, run 'nix log /nix/store/lxx49mf12pmnaa5hpkyi9ddfn3a8zhx7-cni-plugin-flannel-1.0.0-go-modules.drv'.
```

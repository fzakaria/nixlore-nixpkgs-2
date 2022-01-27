From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] k3s: 1.22.3+k3s1 -> 1.23.3+k3s1
Date: Thu, 27 Jan 2022 13:56:31 +0000
Message-ID: <157004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157004
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #156615

THIS IS AN EARLY DRAFT

Building K3s is currently broken so I'm attempting to use buildGoModule instead. It is broken still. Trying to sort out things out. And Yes, I have no idea on what I'm doing. And
I wouldn't mind keeping things as they are if updates weren't broken.

I'll try to mimic this (haven't yet):
https://github.com/k3s-io/k3s/blob/master/scripts/build


UPDATE:
K3s builds when using buildGoModule. But tests are failing still.

Code I'm using:

pkgs/applications/networking/cluster/k3s/default.nix
```
let
  k3sVersion = "1.23.3+k3s1";     # k3s git tag
  k3sCommit = "5fb370e53e0014dc96183b8ecb2c25a61e891e76"; # k3s git commit at the above version
  k3sRepoSha256 = "0vlsqy4iccjmf4nslmr0a7w5pbb4891j2qk5dr5fsbvgdnq6xm6i";
in
    buildGo117Module rec {
      name = "k3s";
      version = k3sVersion;

      src = fetchgit {
        url = "https://github.com/k3s-io/k3s";
        rev = "v${k3sVersion}";
        sha256 = k3sRepoSha256;
      };

      vendorSha256 = "sha256-9+2k/ipAOhc8JJU+L2dwaM01Dkw+0xyrF5kt6mL19G0=";

      subPackages = [ "." ];

      passthru.tests = { inherit (nixosTests) k3s-single-node k3s-single-node-docker; };
    }
```

Please *ignore*:
1) Update script
2) Patch
3) Traefik
4) Junk

Tests are breaking as:

nix build .#k3s.passthru.tests.k3s-single-node
```
Error: unknown command "kubectl" for "kubectl"
Exception: command `k3s kubectl cluster-info` failed (exit code 1)
```
Full logs: https://termbin.com/gi7p

I've added a wrapper, and the wrapper when tested in ./result/bin/* seems fine. The applications are executed as expected.

@euank @bryanasdev000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157004
base-commit: 5b958f0c226edd2a90d1f776cd7db0fdf47276e3

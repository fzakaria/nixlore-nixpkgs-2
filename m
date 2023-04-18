From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-04-18
Date: Tue, 18 Apr 2023 06:01:56 +0000
Message-ID: <226795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [23.05 schedule](https://github.com/NixOS/nixpkgs/issues/223562), this is the last iteration that can contain breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html).

##### Helpful links

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/224806
- - - 
##### Mass breakages
(will be edited based on progress)
- [x] `stdenv` doesn't build on x86_64-darwin
  ```
  error: output '/nix/store/4kg5amiq7hqrj29b88q0nmwmpf42vwal-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/c7ld8w5d3w9y074fpss6i3gfkrw5g6gz-SDKs
  ```
  (Hydra [shows](https://hydra.nixos.org/log/zkw8dy0jqz2ak0ndh9fz19hzwcfda29b-stdenv-darwin.drv) just an empty log)
  Solved by e7eb209fed6d400bab258baece1c6f6f50e14eea
- [x] `haskellPackages.ghc` on aarch64-darwin (only)
  https://hydra.nixos.org/build/216912533#tabs-buildsteps
  https://github.com/NixOS/nixpkgs/pull/227919
- [x] `postgresql` (all versions probably) on aarch64-darwin (only);
  https://hydra.nixos.org/build/216681345#tabs-buildsteps
  ```
  error: output '/nix/store/pyildgppqp611v4wswhcnxwrdma52s22-postgresql-14.7' is not allowed to refer to the following paths:
           /nix/store/dzxdakiazglahca47jz5vagx80wxl1l1-clang-wrapper-11.1.0
  ```
    https://github.com/NixOS/nixpkgs/pull/227919

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226795
base-commit: 1d5ff2163e7a9611d4f808ae2c404f45e1566c36

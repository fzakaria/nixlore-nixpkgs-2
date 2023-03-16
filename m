From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change default nixpkgs' cudaCapabilities
Date: Thu, 16 Mar 2023 23:27:31 +0000
Message-ID: <221564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221564
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subgoals:

1. cuda-maintainers.cachix.org caches nixpkgs imported without custom `config.cudaCapabilities`
2. cuda-maintainers.cachix.org caches master at a higher frequency, but with a shortest `cudaCapabilities` list possible
3. Builds are "reasonably cheap"
4. CUDA maintainers use the same short `cudaCapabilities` list when working on master?
5. Users are unlikely to accidentally use packages built with wrong capabilities. E.g. A100 users don't end up using a `7.5+PTX` build
6. Users that after the change would need to override `cudaCapabilities` do not fail to discover `config.cudaCapabilities`

Steps:

1. [ ] Who uses CUDA in nixpkgs and how? A NixOS Discourse post with a multiple choice poll, listing possible combinations of `cudaCapabilities`.
    1. [ ] Ask about MKL and alternative MPI implementations
    2. [ ] Link to from https://matrix.to/#/#datascience:nixos.org
    3. [ ] Reference https://github.com/Nix-QChem/NixOS-QChem users
    4. [ ] Reference https://github.com/numtide/nixpkgs-unfree
    5. [ ] If there's a new nixpkgs-unfree instance from Domen Kozar, reference that
    6. [ ] Link https://discourse.nixos.org/t/improving-nixos-data-science-infrastructure-ci-for-mkl-cuda/5074/11
    7. [ ] Link https://discourse.nixos.org/t/why-is-the-nix-compiled-python-slower/18717/20?u=sergek
    8. [ ] Link https://discourse.nixos.org/t/petition-to-build-and-cache-unfree-packages-on-cache-nixos-org/17440

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221564

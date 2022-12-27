From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use repro-get as a fixed-output-derivation fetcher in Nixpkgs
Date: Tue, 27 Dec 2022 15:27:54 +0000
Message-ID: <207981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207981
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon a FOSDEM talk titled [Bit-for-bit reproducible builds with Dockerfile](https://fosdem.org/2023/schedule/event/container_reproducible_dockerfile/) which states:

> The second part will introduce a new tool called repro-get [3] which can be used to deterministically install a specific snapshot of apt, dnf, apk, and pacman packages. The packages are fetched by their SHA256 hash from various file providers including HTTP(S) sites, local filesystems, OCI registries, and even IPFS. The repro-get tool is expected to be used for containers in conjunction with the SOURCE_DATE_EPOCH work, but it can also be useful in non-container environments.

If this is true, then we can start using `repro-get` in Nixpkgs as a fixed-output-derivation, to expose ourselves to even more software, and inherit a lot more of the existing software ecosystem. It may also be the case that repro-get gives us the sha256sums ahead of time, like a sort of lock file that we can read with a Nix builtin.

https://github.com/reproducible-containers/repro-get

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207981

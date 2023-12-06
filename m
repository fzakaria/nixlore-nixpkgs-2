From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 06 Dec 2023 18:46:54 +0000
Message-ID: <256324.c1843493222@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1843493222
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a minor refactor which moves the generic builders into a directory (`generic-builders`).

Additionally, rather than having the multiplex builder assume everything using it has a similar directory layout and doing lookups against paths, it now takes additional arguments to shape its behavior: https://github.com/NixOS/nixpkgs/blob/ce282e29dcb9665c2a6b90e94bafe759017dfdc2/pkgs/development/cuda-modules/generic-builders/multiplex.nix#L11-L41

The relevant components in `pkgs/top-level/cuda-packages.nix` now pass those arguments: https://github.com/NixOS/nixpkgs/blob/ce282e29dcb9665c2a6b90e94bafe759017dfdc2/pkgs/top-level/cuda-packages.nix#L92-L115

@SomeoneSerge I also made the Nix file names a bit more consistent, using hyphenation instead of camel case.

Trying to build `nix-cuda-test` now to verify it still works as intended.

EDIT: It does! Built and trained on `x86_64-linux`.

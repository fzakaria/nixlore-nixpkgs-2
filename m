From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Respect global config.cudaSupport
Date: Thu, 20 Jul 2023 15:28:36 +0000
Message-ID: <224068.c1644137878@nixpkgs.nixlore.dev>
In-Reply-To: <224068@nixpkgs.nixlore.dev>
References: <224068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224068#issuecomment-1644137878
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revisiting this PR after a while:

- [ ] This PR assumes that usage of `cudaSupport ? false` (`enableCuda ? false`) is an anti-pattern that makes it too easy to ignore `config.cudaSupport`. For this reason they've been replaced with `cudaSupport ? config.cudaSupport or false`. The two valid ways to declare the `cudaSupport` formal parameter after this change (if accepted) are
  - to read `config.cudaSupport` explicitly (`{ config, cudaSupport ? config.cudaSupport, ... }: ...`),
  - or to make `cudaSupport` a required argument that has to be provided at the `callPackage` invocation (`callPackage ({ cudaSupport, ...}: ...) { inherit (config) cudaSupport; }`)
- [ ] This PR declares `config.cudaSupport` in `pkgs/top-level/config.nix` with the default value of `false`. If this change is accepted the `or false` default value construct in `cudaSupport = config.cudaSupport or false` becomes redundant and should be avoided. Instead, one is to use `inherit (config) cudaSupport`, etc. Tree-wide find-and-sed changes have been applied to reflect this

Only a few changes in this PR were manual. These include the option declaration, and the ucx fix (https://github.com/NixOS/nixpkgs/issues/239182) which wasn't required until we made ucx respect `cudaSupport`

This PR does not introduce anything like `config.cudaCapabilities` which is left for future work

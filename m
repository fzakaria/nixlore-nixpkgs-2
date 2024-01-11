From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 17:39:16 +0000
Message-ID: <260745.rc1449193949@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1448575764@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1448575764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1449193949
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Hydra would just skip the package because it depends on `cudaPackages.*` which have `meta.license.unfree` set. This policy is determined by how you import Nixpkgs, and you need to `import nixpkgs { /* ... */ config.allowUnfree = true; }` (or `allowUnfreePredicate`) to allow the nvidia's licenses.

You'd have to use a separate binary cache, e.g. the one referenced above (or you can always run your own). A longer term nix-community-wide solution needs a little more push to happen

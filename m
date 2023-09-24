From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Sun, 24 Sep 2023 14:40:50 +0000
Message-ID: <256710.c1732587939@nixpkgs.nixlore.dev>
In-Reply-To: <256710@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#issuecomment-1732587939
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding (based on trying the 1.10.1 -> 1.11.0 upgrade and reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix ):

The package version is part of the `-go-modules` derivation name. When the version changes `goModules` will be rebuilt. If the vendored dependencies have changed, then the `vendorHash` won't match and the build will fail. If the vendored dependencies haven't changed then it will build successfully.

I was worried that it might be possible for a new version to build successfully against old modules if you had a cached `goModules`, but I don't think this can happen since the version is part of the derivation name.

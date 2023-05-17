From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `./pkgs/development/node-packages/generate.sh` never ends
Date: Wed, 17 May 2023 13:56:28 +0000
Message-ID: <232411.c1551446705@nixpkgs.nixlore.dev>
In-Reply-To: <232411@nixpkgs.nixlore.dev>
References: <232411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232411#issuecomment-1551446705
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, new packages should be using `buildNpmPackage` (or similar) instead of using the older node2nix-based method, if those packages are supported by `buildNpmPackage` (e.g. see #229475)

We don't really have enough bandwidth ourselves to maintain node2nix and it has a lot of rather problematic issues (the massive size of the `nodePackages` set, which must fetch the metadata and files of ~10k packages, included -- but also it does a lot of things wrong and is based on a rather old model of how npm works)

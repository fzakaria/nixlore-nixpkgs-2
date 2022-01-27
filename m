From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Thu, 27 Jan 2022 21:12:39 +0000
Message-ID: <156663.c1023643239@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1023643239
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but I really don't see how scattering code across a default.nix and common.nix is an improvement. That just makes the code harder to read since you have to constantly switch between mutliple files. It also leads to duplication, e.g. the aws-sdk-cpp argument is an argument to both files.

It's also really weird to have the boehm-gc package depend on `nixVersions`. And having Hydra take `nixVersions` as an argument is poor style since it conveys that it depends on all versions of Nix. It's better to depend on just `nix-unstable`.

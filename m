From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Thu, 23 Mar 2023 09:08:40 +0000
Message-ID: <222155.c1480832167@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#issuecomment-1480832167
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The draft is ready for eager testing. It is used currently in a fork of flake-parts.
https://github.com/hercules-ci/flake-parts/blob/9c9ec49c197754a719f4546dc121ecdaab121ce5/modules/nixpkgs.nix#L23

and you can see a naive test here:
https://github.com/sajban/tests/blob/8b582dab126811ce41bc76d1dc705aa0d0ff8728/nix/perSystem.nix#L9
which overrides the following `mkFlake` import, so `hello` should become `bash` and not `mksh`
https://github.com/sajban/tests/blob/8b582dab126811ce41bc76d1dc705aa0d0ff8728/nix/flakeModule.nix#L8

It will be used soon in [clojix](https://github.com/sajban/clojix), which is an empty repo at time of writing.

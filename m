From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 30 Jul 2022 19:22:13 +0000
Message-ID: <122608.c1200280741@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1200280741
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

finally managed to find some time to take care of this

> I think what this needs is
> 
> 1. rebase


done, fixed a couple of bugs along the way which came up after running `nix-build nixos/tests/docker-tools.nix`

> 2. a test case reproducing rihardsk's problem, assuming it also affects the default pipeline

this was fixed by adding initialiser (`empty_directed_graph`) to following reduce call: 
https://github.com/NixOS/nixpkgs/blob/c2f1a7d9c8e6efb033bd0cbd0c646a0ba2afde55/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib.py#L263-L264

test case exercising this code path added [here](https://github.com/NixOS/nixpkgs/blob/c2f1a7d9c8e6efb033bd0cbd0c646a0ba2afde55/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib_test.py#L187-L199)

> 3. some expectation management regarding the dsl. It's in development and is very likely to change. Worst case, users can delete their pipelines, so that's not terrible, but it is when they don't expect to have to.

is comment next the function argument enough?

https://github.com/NixOS/nixpkgs/blob/c2f1a7d9c8e6efb033bd0cbd0c646a0ba2afde55/pkgs/build-support/docker/default.nix#L840-L841

> 4. merge

your call :)

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] cachix: 1.1 -> 1.3.1
Date: Sat, 18 Mar 2023 20:37:35 +0000
Message-ID: <221167.c1474986218@nixpkgs.nixlore.dev>
In-Reply-To: <221167@nixpkgs.nixlore.dev>
References: <221167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221167#issuecomment-1474986218
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on a (slightly dodgy, docker based) temporary concourse installation suggests that has indeed fixed it.

FWIW I'm not sure going back and bumping the nixpkgs stable branch's cachix is going to be enough if you want to make breaking changes to the cachix protocol and not cause your users pain. e.g. I myself have part of a pipeline that needs to depend on an old-ish nix docker image at the bottom of its bootstrapping process - that image has a pre-1.0 version of the cachix cli.

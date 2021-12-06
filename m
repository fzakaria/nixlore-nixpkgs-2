From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: Pass --curses=no for terse logs
Date: Mon, 06 Dec 2021 02:25:18 +0000
Message-ID: <148605.c986381236@nixpkgs.nixlore.dev>
In-Reply-To: <148605@nixpkgs.nixlore.dev>
References: <148605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148605#issuecomment-986381236
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're contemplating a rebuild of all Bazel packages anyway, would there be any appetite for adding an `overrideBazelAttrs` as well, similar to what is available for Python and others:

https://github.com/NixOS/nixpkgs/blob/b86b6bc5e753919ab4d7c902210234f324d0efa4/pkgs/top-level/python-packages.nix#L30-L44

We're having to do a fair bit of customizing on our Tensorflow (patching in TensorRT, using the non-system grpc, etc), and it's certainly doable with just `override` and `overrideAttrs`, but it would be a lot more straightforward and obvious if the attributes to `buildBazelPackage` could be themselves directly overridden. If people are interested, I can put together a separate PR for it and then the two could go in together.

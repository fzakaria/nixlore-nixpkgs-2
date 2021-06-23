From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Wed, 23 Jun 2021 18:53:33 +0000
Message-ID: <127678.rc657380282@nixpkgs.nixlore.dev>
In-Reply-To: <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev> <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#discussion_r657380282
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/makeWrapper.nix b/nixos/tests/makeWrapper.nix
> @@ -0,0 +1,134 @@
> +import ./make-test-python.nix ({ ... }: {

VM tests are too heavy weight for this. Could you use `runCommand` or `runPythonCommand` instead?

The test can then be listed in `passthru.tests` – [example](https://github.com/NixOS/nixpkgs/blob/997977a64e6501e68543ac9491987556aa38b5c8/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix#L39-L40).

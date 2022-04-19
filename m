From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:23:26 +0000
Message-ID: <169232.rc852740741@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852724205@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852724205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852740741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -69,17 +77,13 @@ stdenv.mkDerivation rec {
> [...]
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests.version = testVersion {
> +      package = _7zz;
> +      command = "7zz --help";
> +    };
> +  };

Well, I followed most discussions in RFC0119 and it seems that the general perception is that `passthru.tests` and `installCheckPhase` should be considered the same: the package shouldn't be merged if it fails. @ofborg will automatically run `passthru.tests`, and nobody should merge packages that don't pass the tests without a good reason.

As an argument for `testVersion`: it does more than the previous test and it is more standard, so I am in favor of keeping it.

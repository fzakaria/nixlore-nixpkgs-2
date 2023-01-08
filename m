From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avr-gcc, simavr: fix build on Darwin
Date: Sun, 08 Jan 2023 20:07:13 +0000
Message-ID: <208657.rc1064195364@nixpkgs.nixlore.dev>
In-Reply-To: <208657.rc1064044337@nixpkgs.nixlore.dev>
References: <208657@nixpkgs.nixlore.dev> <208657.rc1064044337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208657#discussion_r1064195364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/simavr/setup-hook-darwin.sh b/pkgs/development/tools/simavr/setup-hook-darwin.sh
> @@ -0,0 +1,31 @@
> [...]
> +    export NIX_LDFLAGS=""
> +}
> +
> +# This is pretty hacky, but this hook _must_ run after `linkSystemCoreFoundationFramework`.
> +function runFixupCFlagsForDarwinLast() {
> +    preConfigureHooks+=(fixupCFlagsForDarwin)
> +}
> +postUnpackHooks+=(runFixupCFlagsForDarwinLast)

There should be a way to disable the setup-hook just in case it is undesirable. Right now this is not possible. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytest-xdist/setup-hook.sh#L19 for an example

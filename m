From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avr-gcc, simavr: fix build on Darwin
Date: Sat, 07 Jan 2023 20:34:09 +0000
Message-ID: <208657.rc1064044337@nixpkgs.nixlore.dev>
In-Reply-To: <208657.patch.6e13168f479f@nixpkgs.nixlore.dev>
References: <208657@nixpkgs.nixlore.dev> <208657.patch.6e13168f479f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208657#discussion_r1064044337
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

There should be a way to disable this

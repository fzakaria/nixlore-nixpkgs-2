From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avr-gcc, simavr: fix build on Darwin
Date: Sat, 07 Jan 2023 21:14:18 +0000
Message-ID: <208657.rc1064047827@nixpkgs.nixlore.dev>
In-Reply-To: <208657.rc1064044337@nixpkgs.nixlore.dev>
References: <208657@nixpkgs.nixlore.dev> <208657.rc1064044337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208657#discussion_r1064047827
X-GitHub-Login: tpwrules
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

Can you clarify what you mean by `this`? AFAIK these flags need to be present for the compiler which builds simavr and targets darwin, but the problem is the compiler which builds the test firmware and targets avr rejects the flags. This hook splits the flags so the avr compiler does not see flags it does not like. If the flags are missing completely, simavr probably will not build.

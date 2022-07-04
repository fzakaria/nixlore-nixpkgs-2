From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Mon, 04 Jul 2022 11:24:09 +0000
Message-ID: <179472.rc912906096@nixpkgs.nixlore.dev>
In-Reply-To: <179472.rc912364689@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.rc912364689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r912906096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -53,11 +54,13 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> -    export PATH="$PATH:${lib.getOutput "test" bluez}/test";
> +    ${if doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";

That would fix evaluation by just falling back to `out` output, which does not contain the file.

I guess the issue is that we are limiting the test output to `x86_64`:

https://github.com/NixOS/nixpkgs/blob/025f00750d07df498b42bd6ebea38c6802fe9857/pkgs/os-specific/linux/bluez/default.nix#L108

Removing the output was introduced in:

https://github.com/NixOS/nixpkgs/commit/0bbdba2d119caa0fccf48529cf374df7075403d2

but it does not make much sense to me.

I would probably make installing the `test` output unconditional.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 28 Jun 2023 04:27:22 +0000
Message-ID: <235230.rc1244653453@nixpkgs.nixlore.dev>
In-Reply-To: <235230.rc1241978189@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.rc1241978189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1244653453
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -403,6 +404,15 @@ rec {
>  
>    mkSystem = components:
>      assert types.parsedPlatform.check components;
> +    assert ((components.kernel == kernels.ghcjs) != (components.cpu == cpuTypes.javascript))
> +           -> throw "cpu==\"javascript\" and kernel==\"ghcjs\" are valid only with each other; you attempted to use cpu==\"${components.cpu.name}\" with kernel==\"${components.kernel.name}\"";

Ah, good call: f1bdbaf9620f82cff0a5bf2260b2c117463a1165

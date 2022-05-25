From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 20:19:45 +0000
Message-ID: <150771.rc882082088@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc882006088@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc882006088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r882082088
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -147,6 +147,51 @@ in runBuildTests {
> [...]
> +  testKeyValueDuplicateKeys = {
> +    drv = evalFormat formats.keyValue { listsAsDuplicateKeys = true; } {
> +      bar = [ null true "test" 1.2 10 ];
> +      baz = false;
> +      qux = "qux";
> +    };
> +    expected = ''
> +      bar=null

It shouldn't be removed or it won't be possible to format `types.nullOr` keys.

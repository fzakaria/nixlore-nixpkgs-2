From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 20:14:13 +0000
Message-ID: <150771.rc882077801@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc882006088@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc882006088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r882077801
X-GitHub-Login: roberth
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

> What would that do? Would it not print the key/value if value == null?

That's one way to do it, matching `mkDerivation`. Another way is to remove it from the type so it isn't advertised and won't be used.

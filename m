From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 18:49:28 +0000
Message-ID: <150771.rc882006088@nixpkgs.nixlore.dev>
In-Reply-To: <150771@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r882006088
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

I suppose rendering `null` as `"null"` is consistent with the other formats.
This will be a small UX problem when people expect something specific from `null`, but they get `"null"` instead because nulls aren't a thing in some config format. It'd be easier just to leave it out for now. If you need it, you can make it configurable with the format parameters.

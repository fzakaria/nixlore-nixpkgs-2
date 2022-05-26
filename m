From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Thu, 26 May 2022 13:09:37 +0000
Message-ID: <150771.rc882652024@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc882006088@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc882006088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r882652024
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

Modules that rely on that would not configure the format to disallow `null`.

A dynamic set of keys can also be achieved with `optionalAttrs`, `filterAttrs` and as is the case with `attrsOf`, `mkIf`.

It's ok to add features later, so I consider this thread resolved.

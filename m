From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Sun, 23 May 2021 18:18:21 +0000
Message-ID: <123712.rc637582879@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc637570566@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc637570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r637582879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -1,13 +1,26 @@
> [...]
> +, icu
> +, graphite2
> +, harfbuzz # The icu variant uses and propagates the non-icu one.
> +, ApplicationServices
> +, CoreText
>  , withCoreText ? false
>  , withIcu ? false # recommended by upstream as default, but most don't needed and it's big
>  , withGraphite2 ? true # it is small and major distros do include it

Alternately,

you can define `withIntrospection` in a `let` block as not to clutter the inputs with stuff noone will override anyway.

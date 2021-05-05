From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 17:46:47 +0000
Message-ID: <104712.rc626774648@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626741538@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626741538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626774648
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      meta = with lib; {
> +        description = "A collection of wordlists useful for security testing";
> +        maintainers = with maintainers; [ pamplemousse ];
> +      };
> +    };
> +in {
> +  pkgs = scopedWordlists;

> I think this would create paths like `security-wordlists.pkgs.wfuzz`

Yes, it does.

> Wouldn't it we want a scope more like `security-wordlists.wfuzz`...

Not sure that would fit the use cases highlighted in https://github.com/Pamplemousse/nixpkgs/blob/wordlists/doc/builders/packages/security-wordlists.section.md#usage ...

And AFAIR, I wanted it to have some consistency with other parts of `nixpkgs`;
In particular, being familiar `python`, I was aiming to "replicate" its structure:
  * `python` --> `security-wordlists`, a package. The latter builds two `bin/`: `wordlists` and `wordlists_path`;
  * `python.pkgs` --> `security-wordlists.pkgs`, a set of "sub-packages". The latter being the lists per se.

> Other thing, is that maybe we should call it lists instead of pkgs? pkgs sound more like binaries/libraries.

Why not. But again, what about consistency across `nixpkgs` (https://github.com/FRidh/rfcs/blob/83/rfcs/0083-common-interface-package-sets.md)?
And in the end, a wordlist is a package (see for example to import in an expression: https://github.com/Pamplemousse/nixpkgs/blob/wordlists/doc/builders/packages/security-wordlists.section.md#in-an-expression)...

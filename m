From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 13:10:57 +0000
Message-ID: <165540.rc834289995@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc834147893@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc834147893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834289995
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +            '';
> +            # TODO: Change the type of this option to a submodule with a
> +            # freeformType, so that individual arguments can be documented
> +            # separately
> +            description = ''
> +              Additional arguments passed to each module in addition to ones
> +              like <literal>lib</literal>, <literal>config</literal>,
> +              <literal>pkgs</literal>, <literal>modulesPath</literal> for

> These are NixOS-specific and don't belong in the generated documentation of other configuration systems. They are better documented as freeform options.

I should reword this sentence (there's a `for nixpkgs` afterwards, but it's very ambiguous). I think it's valid to mention `pkgs` and `modulesPath` in this documentation because there's no other place where these are documented currently, and NixOS modules are by far the most common use case. With a freeform type we should be able to make this documentation NixOS-specific in the future though.

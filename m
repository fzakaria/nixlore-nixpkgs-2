From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 23:57:49 +0000
Message-ID: <221109.rc1139465831@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139465831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-system.nix b/nixos/lib/eval-config-system.nix
> @@ -0,0 +1,56 @@
> [...]
> +    # TODO (during review): critically revise & discuss! (and then remove this line :-)
> +    noUserModules = standardModules;
> +
> +    # Standard Modules: Gather standard modules that are always part of a standard
> +    #                   configuration and place them into extra arguments so that
> +    #                   a configuration can reproduce a variant of itself inside
> +    #                   the module system.
> +    standardModules = let

Preserving the name for easy comparison. For this PR, making the *change* easy to understand is more important than achieving the perfect end product. Further improvements can be made when the dust settles. (Hoping for no dust at all, but you never know.)

```suggestion
    # A NixOS where almost all of the effects of `modules` are not applied,
    # The `modules` module argument _is_ set to the caller's modules though (is this good??)
    noUserModules = let
```

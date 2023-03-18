From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sat, 18 Mar 2023 19:44:26 +0000
Message-ID: <221109.rc1141123277@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139465831@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139465831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1141123277
X-GitHub-Login: blaggacao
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

Agreed! We don't need to fix (internal) semantics in this PR, here. Maintaining `noUserModules` but changing the code comment to reflect the new story that there are `baseModules` and `baseModules'` (i.e. `noUserModules`)

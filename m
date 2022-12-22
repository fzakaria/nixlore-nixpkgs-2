From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 16:48:13 +0000
Message-ID: <207187.rc1055654010@nixpkgs.nixlore.dev>
In-Reply-To: <207187.rc1055628282@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.rc1055628282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055654010
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -29,6 +43,17 @@ with lib;
>        '';
>      };
>  
> +    _module.assertAndWarn = mkOption {

That PR _was_ a module-internal implementation of assertions and warnings though, it added support for them to any module (including submodules) since `_module.checks` is added by default. This is in contrast to this PR here, which is opt-in for modules.

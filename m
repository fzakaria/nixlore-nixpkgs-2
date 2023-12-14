From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Thu, 14 Dec 2023 22:51:37 +0000
Message-ID: <260962.rc1427383775@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1427383775
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,205 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.inadyn;
> +
> +  # check if a value of an attrset is not null or an empty collection
> +  nonEmptyValue = _: v: ! isNull v && v != [ ] && v != { };

here it is recommended to use `== null`: https://nixos.org/manual/nix/stable/language/builtins.html#builtins-isNull

```suggestion
  nonEmptyValue = _: v: v != null && v != [ ] && v != { };
```

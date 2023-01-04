From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 11:08:28 +0000
Message-ID: <208227.rc1061372596@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059156884@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059156884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061372596
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -869,9 +869,17 @@ rec {
> [...]
> -    if opt.type.getSubModules or null == null
> +    builtins.addErrorContext ''
> +      while evaluating the type of option `${showOption loc}`
> +
> +      ====================================
> +      A possible cause for this error is that `${showOption loc}` has a recursively
> +      defined type that does not use `types.recursive`.
> +      ====================================

I've added a test

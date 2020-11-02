From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-moduls: clarify future of vend tool
Date: Mon, 02 Nov 2020 15:25:41 +0000
Message-ID: <102426.rc516048876@nixpkgs.nixlore.dev>
In-Reply-To: <102426.rc515747024@nixpkgs.nixlore.dev>
References: <102426@nixpkgs.nixlore.dev> <102426.rc515747024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102426#discussion_r516048876
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -22,6 +22,7 @@
>  , deleteVendor ? false
>  # Whether to run the vend tool to regenerate the vendor directory.
>  # This is useful if any dependency contain C files.
> +# TODO: adapt to https://github.com/go-modules-by-example/index/blob/master/012_modvendor/README.md

> We don't want to re-add this method that (ab)uses FOD.

In that regard you are comparing apples to oranges, don't you? This method is no different from the current implementation, the only difference is it also fetches non go files that reside in a directory that does not have go files.

But as an aside, any fetch is a fixed output derivation if the source and transport cannot be trusted.

So why the heck is it bad to have two fixed output derivations if building a go _module_ effectively involves two step fetching?

There is no chance one could catch the (real) problem of source mutability, anyways. For that nix community would have to host an instance of athens.

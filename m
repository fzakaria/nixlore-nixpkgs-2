From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 23:55:19 +0000
Message-ID: <234311.rc1241334876@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1241297907@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1241297907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241334876
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -195,7 +205,7 @@ let
>      inherit kernelPatches randstructSeed extraMakeFlags extraMeta configfile;
>      pos = builtins.unsafeGetAttrPos "version" args;
>  
> -    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
> +    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; } // lib.optionalAttrs withRust { CONFIG_RUST = "y"; };

sadly this is a bit of a hack. `manualConfig` gets the kernel config passed as a text file (derivation) `configfile` and such can not do eval decisions based on this. the `config` attribute set is _supposed_ to be the nix attrset representation of the `configfile` contents, but I suppose because of performance reasons we only pass the options that are actually interpreted by manualConfig.
Anyways without this, manualConfig will not know for eval (specifying dependencies) if the config is rust-enabled.

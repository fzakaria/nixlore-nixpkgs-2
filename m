From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 21:56:39 +0000
Message-ID: <234311.rc1241297907@nixpkgs.nixlore.dev>
In-Reply-To: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241297907
X-GitHub-Login: alyssais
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

Why do we need to do this for Rust, but not most other options?

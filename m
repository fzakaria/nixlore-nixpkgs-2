From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Thu, 21 Jul 2022 19:54:44 +0000
Message-ID: <180988.rc927051961@nixpkgs.nixlore.dev>
In-Reply-To: <180988.rc917982758@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev> <180988.rc917982758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#discussion_r927051961
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -96,100 +83,107 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    install_name_tool -id "$out/lib/libMoltenVK.dylib" "$out/lib/libMoltenVK.dylib"
> +    codesign -s - -f "$out/lib/libMoltenVK.dylib"
>    '';
>  
>    meta = {
> -    description = "A Vulkan Portability implementation built on top of Apple’s Metal API";
> +    description =
> +      "A Vulkan Portability implementation built on top of Apple’s Metal API";

Not sure how that got introduced. I changed it back. I ran `nixpkgs-fmt`, but it’s apparently not very opinionated on this and accepted it either way.

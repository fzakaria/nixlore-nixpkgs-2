From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guid: fix compilation of Setup.hs and disable tests
Date: Sun, 24 May 2020 08:03:03 +0000
Message-ID: <88754.rc429610444@nixpkgs.nixlore.dev>
In-Reply-To: <88754.rc429609008@nixpkgs.nixlore.dev>
References: <88754@nixpkgs.nixlore.dev> <88754.rc429609008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88754#discussion_r429610444
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -750,4 +750,9 @@ self: super: builtins.intersectAttrs super {
>      '';
>    });
>  
> +  # Fix compilation of Setup.hs and disable tests since it's empty
> +  guid = overrideCabal (super.guid) (drv: {
> +    prePatch = "sed -i '1d' Setup.hs";

This removes the module declaration at the first line of Setup.hs.

Upstream already notified about it but unresponsive. This package is dependency of many packages in haskell ecosystem and I'm trying to fix it to use nix in unison compiler source.

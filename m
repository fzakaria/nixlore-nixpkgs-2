From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: use overrideAttrs in the wrapper
Date: Tue, 22 Nov 2022 13:10:27 +0000
Message-ID: <202225.rc1029308205@nixpkgs.nixlore.dev>
In-Reply-To: <202225.patch.40d493c5fbe1@nixpkgs.nixlore.dev>
References: <202225@nixpkgs.nixlore.dev> <202225.patch.40d493c5fbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202225#discussion_r1029308205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -30,13 +30,67 @@ in
> [...]
> +      {
>  
> -      inherit (overridenUnwrappedGir) meta;
> +        pname = "gobject-introspection-wrapped";
> +        passthru = previousAttrs.passthru // {
> +          unwrapped = overridenUnwrappedGir;
> +        };
> +        phases = [ "fixupPhase" ]; # don't remove, it is valid to set phases here.

Can we not replace it with dontConfigure, dontBuild and dontInstall?

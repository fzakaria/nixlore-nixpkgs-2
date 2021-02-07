From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic: allowAliases should default to false if unset
Date: Sun, 07 Feb 2021 04:10:28 +0000
Message-ID: <112256.rc571532593@nixpkgs.nixlore.dev>
In-Reply-To: <112256.patch.7b78a6b4abf6@nixpkgs.nixlore.dev>
References: <112256@nixpkgs.nixlore.dev> <112256.patch.7b78a6b4abf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112256#discussion_r571532593
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -153,7 +153,7 @@ let
>        }) mkDerivation;
>  
>        # Slated for deprecation in 21.11
> -      lib = if config.allowAliases then builtins.trace
> +      lib = if config.allowAliases or false then builtins.trace

I think showing the warning would be a better default, since this deprecation is fairly recent and not all configurations may have updated their `stdenv.lib` usage.

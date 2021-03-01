From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 01 Mar 2021 22:05:50 +0000
Message-ID: <113932.rc585083673@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc585076809@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc585076809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r585083673
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -139,13 +139,38 @@ let
> [...]
> +      sha256 = "sha256-TwKT7Z9qa3fkfUHvq+YvMxnobvyL+DzFhzMET7xvkhE=";
>      };
>  
> -    # We don't have access to the codesign executable, so we patch this out.
> -    # For more information, see: https://github.com/fish-shell/fish-shell/issues/6952
> -    patches = lib.optional stdenv.isDarwin ./dont-codesign-on-mac.diff;
> +    # Fix FHS paths in tests
> +    postPatch = ''

Ups, got confused in the rebase. Fixed, thanks for noticing!

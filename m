From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 17:34:46 +0000
Message-ID: <180557.rc917017759@nixpkgs.nixlore.dev>
In-Reply-To: <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r917017759
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,32 @@
> [...]
> +
> +    Example:
> +      evalOverlay (final: prev: { a = 42; })
> +      => { a = 42 }
> +  */
> +  callOverlay = overlay:
> +    let
> +      result = overlay (pkgs.extend overlay) pkgs;

`pkgs.extend` creates a new instance of nixpkgs. And the user will only know about it if they read the code of `callOverlay`. At a minimum, this should be documented in the function documentation.

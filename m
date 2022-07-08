From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 17:44:12 +0000
Message-ID: <180557.rc917023974@nixpkgs.nixlore.dev>
In-Reply-To: <180557.rc917017759@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.rc917017759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r917023974
X-GitHub-Login: gytis-ivaskevicius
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

As far as I know, it just applies a single overlay on top of `pkgs` which is super cheap. It does not evaluate everything over again.
I will double-check that this weekend.

An alternative approach would be to take care of `pkgs.pkgs` attribute and `pkgs.callPackage` (And quite possibly other edge cases that I cant think of?), and it won't be clean and probably about as efficient as `pkgs.extend`

How would you approach this?

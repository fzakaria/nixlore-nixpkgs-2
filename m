From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: refactor derivation and Darwin support
Date: Tue, 07 Jun 2022 14:04:21 +0000
Message-ID: <175851.rc891274745@nixpkgs.nixlore.dev>
In-Reply-To: <175851.rc891203505@nixpkgs.nixlore.dev>
References: <175851@nixpkgs.nixlore.dev> <175851.rc891203505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175851#discussion_r891274745
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
> @@ -70,32 +72,17 @@ let
> [...]
> -        patches = old.patches or [ ] ++ [
> -          # Apply MoltenVK’s DXVK compatability patch. This is needed to fake support for certain
> -          # extensions. There is no package for a patched MoltenVK to avoid any confusion by users
> -          # whether they should use it. Except with DXVK, the answer is always no.
> -          old.passthru.dxvkPatch
> -        ];
> -      });
> +      lib.warn "patchMoltenVK is deprecated, does nothing, and is no longer necessary. Use MoltenVK directly." moltenvk;

It’s not being used in nixpkgs and shouldn’t be. I included the warning to meet the criteria for backporting to 22.05 in case someone was using it in their configs. I can remove it and drop the backport if that would help avoid breakage.

To be honest, I don’t know how many people other than me are actually using this particular set up, so it may be a non-issue in practice.

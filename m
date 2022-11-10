From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.59 -> 0.3.60
Date: Thu, 10 Nov 2022 22:38:37 +0000
Message-ID: <200551.rc1019674602@nixpkgs.nixlore.dev>
In-Reply-To: <200551.patch.1215a5fbfea6@nixpkgs.nixlore.dev>
References: <200551@nixpkgs.nixlore.dev> <200551.patch.1215a5fbfea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200551#discussion_r1019674602
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -107,10 +106,10 @@ let
> [...]
>        ./0095-spa-data-dir.patch
>  
> -      # remove when updating to 0.3.60
> -      (fetchpatch { # filter-chain: iterate the port correctly
> -        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/94a64268613adac8ef6f3e6c1f04468220540d00.patch";
> -        sha256 = "sha256-IDTB7NgadgR3vKv97Nvd9pBfnOnMi21YsvLdD1Ew7HE=";
> +      # FIXME: remove in 0.3.61
> +      (fetchpatch {

Would be nice to add the message of the commit being backported or at least a short explanation why the patch is needed. (the patch itself is good, I was going to suggest pulling it in before I saw you'd already done that)

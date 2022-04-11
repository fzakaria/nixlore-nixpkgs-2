From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 13:04:04 +0000
Message-ID: <168194.rc847303696@nixpkgs.nixlore.dev>
In-Reply-To: <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847303696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -194,6 +194,21 @@ rec {
>        (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
>      '';
>  
> +  /* Remove packages of packagesToRemove from packages, based on their names

One reason I was reluctant to move this to some more official place like `lib` is that the function is terrible – both due to its quadratic complexity and reliance on package names (which is an ugly hack, IMO, just see what pains `nix-env` causes us).

So if we wanted to make it global like this, we would need to at least adjust the comment to warn against the usage of the function.

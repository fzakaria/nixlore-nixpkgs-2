From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Mon, 30 Nov 2020 22:16:05 +0000
Message-ID: <105319.rc532939054@nixpkgs.nixlore.dev>
In-Reply-To: <105319.patch.9255d399ba3c@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev> <105319.patch.9255d399ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#discussion_r532939054
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -357,14 +357,8 @@ in
> [...]
> -      # Doing these one by one seems silly, but we currently lack a better
> -      # construct for handling common pam configs.
> -      security.pam.services.gdm.enableKwallet = true;
> -      security.pam.services.kdm.enableKwallet = true;
> -      security.pam.services.lightdm.enableKwallet = true;
> -      security.pam.services.sddm.enableKwallet = true;
> +      security.pam.services.kde = { modules.unix.allowNullPassword = true; };
> +      security.pam.modules.kwallet.enable = true;

Let's make sure this is really what we want.

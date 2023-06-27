From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Tue, 27 Jun 2023 20:37:06 +0000
Message-ID: <228387.rc1244322694@nixpkgs.nixlore.dev>
In-Reply-To: <228387.rc1192398996@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.rc1192398996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1244322694
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -236,57 +245,67 @@ in
> [...]
> +              # extraRules
> +              ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
> +
> +              # extraConfig
> +              ${cfg.extraConfig}
> +
> +              # "root" is allowed to do anything.
> +              permit nopass keepenv root

Probably, but changing it now will break backwards computability. It is possible to add an option with that as default, but modifying it is an unlikely scenario, and can be done by replace the configuration entirely anyway.

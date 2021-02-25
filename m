From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 19:52:31 +0000
Message-ID: <101071.rc583121367@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583121367
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +    environment.systemPackages = [
> +      pkgs.apparmor-utils
> +      pkgs.apparmor-bin-utils
> +    ];
> +    environment.etc."apparmor.d".source = pkgs.linkFarm "apparmor.d" (
> +      # It's important to put only enabledPolicies here and not all cfg.policies
> +      # because aa-remove-unknown reads profiles from all /etc/apparmor.d/*
> +      lib.mapAttrsToList (name: p: {inherit name; path=p.profile;}) enabledPolicies ++

This  could do with some reformatting. It looks pretty cramped. At first it looked like you tried to check for equality but forgot an equals sign.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 27 Jan 2022 11:27:07 +0000
Message-ID: <139075.rc793512646@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc792613676@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc792613676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r793512646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -277,16 +275,21 @@ in
> [...]
> -      # has so many GC roots.
> -      gc-check-reachability = false
> -    '';
> +    nix.settings = mkMerge [
> +      {
> +        keep-outputs = true;
> +        keep-derivations = true;
> +        nix.settings.trusted-users = [ "hydra-queue-runner" ];

There's talk about removing the nixUnstable it depends on in favor of using flakes to install hydra. Maybe someone will maintain a "stable" hydra instead, if there's even such a thing.

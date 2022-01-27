From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 27 Jan 2022 11:24:08 +0000
Message-ID: <139075.rc793510541@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc792613676@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc792613676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r793510541
X-GitHub-Login: ShamrockLee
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

> hydra is about to be removed iiuc

How? (just an off-topic question)

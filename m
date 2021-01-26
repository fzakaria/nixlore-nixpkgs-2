From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 01:17:10 +0000
Message-ID: <109393.rc564148972@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564063247@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564063247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564148972
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  ### interface
> +
> +  options = {
> +    services.bee-clef = {
> +      enable = mkEnableOption "clef external signer instance for Ethereum Swarm Bee";
> +
> +      data-dir = mkOption {

@aanderse the situation here is that `bee` also has a setting called `data-dir` and `bee-clef` is really just a sidekick of bee. so it's either consistency between `bee` and `bee-clef`, or with the rest of the packages.

i would vote for the consistency between these two; i.e. no changes. `bee` uses the autogeneration magic that you have set up (thanks!), which uses `bee`'s vanilla config variable names, where it is called `data-dir`.

what do you think?

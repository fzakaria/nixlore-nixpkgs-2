From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 03:42:07 +0000
Message-ID: <109393.rc564198195@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564063247@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564063247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564198195
X-GitHub-Login: aanderse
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

Conceptually these are different. `services.bee-clef.data-dir` is an entirely made up for NixOS thing, while `services.bee.settings` is a direct representation of the `bee` configuration file. `services.foo.*` are NixOS options that don't need to follow naming conventions used by the software (and often don't)... so I see value in using standard NixOS naming conventions here.

Like I said, though, just my opinion and you should feel no obligation to follow my suggestion here.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:57:59 +0000
Message-ID: <109561.rc562224299@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562224299
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +  config = lib.mkMerge [
> +    (lib.mkIf cfg.enable {
> +      systemd.services.matrix-dendrite = {
> +        description = "Dendrite Matrix homeserver";
> +        after = [
> +          "network.target"
> +        ] ++ lib.optionals (cfg.generate_private_key == true) [
> +          "matrix-dendrite-key-generator.service"

This `after` constraint shouldn't be necessary, since the key generator already has `before = [ matrix-dendrite ]`, which is the inverse of this one.

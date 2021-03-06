From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 06 Mar 2021 10:54:03 +0000
Message-ID: <113940.rc588867154@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r588867154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
> @@ -0,0 +1,209 @@
> [...]
> +  in
> +    mkIf (0 < instanceCount) {
> +      # if we ever want to have rules.js under /etc/bee-clef/
> +      # environment.etc."bee-clef/rules.js".source = ${cfg.package}/rules.js
> +
> +      environment.systemPackages =
> +        let
> +          # TODO this can probably be done much better

This functionality is available as a stdenv bash function as well, so you can do this inside the `bee-clef-cli-tools` derivation. https://nixos.org/manual/nixpkgs/stable/#fun-substituteAll

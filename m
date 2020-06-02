From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: allow arbitrary yaml functions
Date: Tue, 02 Jun 2020 12:37:37 +0000
Message-ID: <89337.rc433841861@nixpkgs.nixlore.dev>
In-Reply-To: <89337.rc433643894@nixpkgs.nixlore.dev>
References: <89337@nixpkgs.nixlore.dev> <89337.rc433643894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89337#discussion_r433841861
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -13,7 +13,7 @@ let
>      ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out
>      # Hack to support secrets, that are encoded as custom yaml objects,
>      # https://www.home-assistant.io/docs/configuration/secrets/
> -    sed -i -e "s/'\!secret \(.*\)'/\!secret \1/" $out
> +    sed -i -e "s/'\!\([^[:space:]]\+\) \(.*\)'/\!\1 \2/" $out

I understand that as if you want a literal exclamation mark at the beginning of your string use "!!something" => "!something". Is that correct?

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Tue, 27 Oct 2020 13:24:10 +0000
Message-ID: <101849.rc512687155@nixpkgs.nixlore.dev>
In-Reply-To: <101849.rc512681270@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev> <101849.rc512681270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#discussion_r512687155
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -3,32 +3,110 @@
> [...]
> +
> +    # write NixOS settings
> +    cat <<'EOF' > settings.yml
> +      ${generators.toYAML { } cfg.settings}
> +    EOF
> +
> +    # merge the two files
> +    ${pkgs.yq-go}/bin/yq m -P -i settings.yml "$default"

I asked that myself, but surprisingly it's working as expected. In particular, it's merging the `engine` list like a set.
For example, I'm redefining the API keys for a bunch of engines and the result is applying the changes but keeping every other property.
